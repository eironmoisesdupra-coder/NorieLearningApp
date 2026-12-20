import base64
import unittest
from io import BytesIO
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from PIL import Image

from generate_image import generate


class ImageGenerationTest(unittest.TestCase):
    settings = {
        'AI_IMAGE_ENDPOINT': 'https://example.services.ai.azure.com/openai/v1/images/generations',
        'AI_IMAGE_MODEL': 'test-deployment',
        'AI_IMAGE_API_KEY': 'placeholder',
    }

    @patch('generate_image.requests.post')
    def test_draft(self, post):
        png = BytesIO()
        Image.new('RGB', (8, 8)).save(png, 'PNG')
        post.return_value.status_code = 200
        post.return_value.json.return_value = {'data': [{'b64_json': base64.b64encode(png.getvalue()).decode()}]}
        with TemporaryDirectory() as directory:
            draft = generate('A purple dragon', self.settings, Path(directory))
            self.assertEqual(draft.read_bytes(), png.getvalue())
        self.assertEqual(post.call_args.kwargs['json']['model'], 'test-deployment')
        self.assertFalse(post.call_args.kwargs['allow_redirects'])

    @patch('generate_image.requests.post')
    def test_configuration_and_bad_response(self, post):
        with TemporaryDirectory() as directory:
            output = Path(directory)
            with self.assertRaises(ValueError):
                generate('Vault', dict(self.settings, AI_IMAGE_ENDPOINT='https://example.org'), output)
            post.assert_not_called()
            post.return_value.status_code = 200
            post.return_value.json.return_value = {'data': [{'b64_json': 'YWJj'}]}
            with self.assertRaisesRegex(ValueError, 'valid base64 PNG'):
                generate('Vault', self.settings, output)
            post.return_value.status_code = 401
            with self.assertRaisesRegex(ValueError, 'HTTP 401'):
                generate('Vault', self.settings, output)
            self.assertFalse(list(output.iterdir()))