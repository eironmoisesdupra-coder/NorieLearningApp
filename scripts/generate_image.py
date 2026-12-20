"""Generate a local Norie artwork draft with Azure OpenAI."""

import argparse
import base64
import os
import re
from io import BytesIO
from pathlib import Path
from uuid import uuid4

import requests
from dotenv import dotenv_values
from PIL import Image


ROOT = Path(__file__).resolve().parents[1]


def generate(prompt, settings, output):
    endpoint = settings.get('AI_IMAGE_ENDPOINT') or ''
    model = settings.get('AI_IMAGE_MODEL')
    key = settings.get('AI_IMAGE_API_KEY')
    if not model or not key or not re.fullmatch(
        r'https://[a-zA-Z0-9-]+\.(?:services\.ai\.azure\.com|openai\.azure\.com)'
        r'/openai/v1/images/generations', endpoint
    ):
        raise ValueError('Check AI_IMAGE_MODEL, AI_IMAGE_API_KEY and AI_IMAGE_ENDPOINT.')
    if not prompt.strip():
        raise ValueError('Provide a non-empty image prompt.')
    response = requests.post(
        endpoint, headers={'api-key': key},
        json={'model': model, 'prompt': prompt, 'n': 1},
        timeout=(10, 300), allow_redirects=False,
    )
    if response.status_code != 200:
        raise ValueError(f'Azure image request failed (HTTP {response.status_code}).')
    try:
        encoded = response.json()['data'][0]['b64_json']
        image_bytes = base64.b64decode(encoded, validate=True)
        with Image.open(BytesIO(image_bytes), formats=['PNG']) as image:
            image.load()
    except (KeyError, IndexError, TypeError, ValueError, OSError, Image.DecompressionBombError):
        raise ValueError('Azure did not return a valid base64 PNG.') from None
    output.mkdir(parents=True, exist_ok=True)
    path = output / f'norie-{uuid4().hex}.png'
    with path.open('xb') as draft:
        draft.write(image_bytes)
    return path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('prompt')
    args = parser.parse_args()
    settings = {**dotenv_values(ROOT / '.env', interpolate=False), **os.environ}
    try:
        print(generate(args.prompt, settings, ROOT / 'build' / 'generated-images'))
    except requests.RequestException:
        parser.error('Azure request failed. Check connectivity before retrying.')
    except (ValueError, OSError) as error:
        parser.error(str(error))


if __name__ == '__main__':
    main()