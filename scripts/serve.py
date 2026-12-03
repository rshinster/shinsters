"""Local preview of web/ that tells the browser never to cache, so edits show on reload.

Usage: python3 scripts/serve.py [port]   (what `make serve` runs)
"""

import functools
import http.server
import sys

DEFAULT_PORT = 8080
WEB_ROOT = "web"


class NoCacheHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()


def main():
    port = int(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_PORT
    handler = functools.partial(NoCacheHandler, directory=WEB_ROOT)
    with http.server.ThreadingHTTPServer(("", port), handler) as server:
        print(f"Serving {WEB_ROOT}/ at http://localhost:{port} (no browser cache)")
        server.serve_forever()


if __name__ == "__main__":
    main()
