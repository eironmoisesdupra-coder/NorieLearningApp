"""Serve the local screen lab without exposing the repository or copying assets."""

import argparse
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlsplit

LAB = Path(__file__).resolve().parent
WEB = LAB.parents[1] / 'build' / 'web'
BASE = '/NorieLearningApp/'


class ScreenLab(SimpleHTTPRequestHandler):
    def translate_path(self, path):
        route = urlsplit(path).path
        if route in ('/', '/lab.html'):
            return str(LAB / 'index.html')
        if route == '/beta-report.json':
            return str(LAB.parents[1] / 'build' / 'beta-report.json')
        if not route.startswith(BASE):
            return str(WEB / '.missing')
        return super().translate_path(route[len(BASE):])

    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(WEB), **kwargs)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--port', type=int, default=48728)
    parser.add_argument('--web', type=Path, default=WEB)
    options = parser.parse_args()
    WEB = options.web.resolve()
    index = WEB / 'index.html'
    if not index.exists() or f'<base href="{BASE}">' not in index.read_text(encoding='utf-8'):
        parser.error(f'Build first: flutter build web --release --base-href {BASE} --no-web-resources-cdn')
    with ThreadingHTTPServer(('127.0.0.1', options.port), ScreenLab) as server:
        print(f'Screen lab: http://127.0.0.1:{options.port}/lab.html', flush=True)
        server.serve_forever()