PORT ?= 8080

.PHONY: serve api-install api-test api-check api-index api-search api-lint api-format api-mcp api-inspect api-chat api-eval api-serve verify

serve:
	python3 -m http.server $(PORT) -d web

api-install:
	cd api && npm ci

api-test:
	cd api && npm test

api-check:
	cd api && npm run check

api-lint:
	cd api && npm run lint

api-format:
	cd api && npm run format

api-index:
	cd api && npm run index

api-search:
	cd api && npm run -s search -- "$$q"

api-mcp:
	cd api && npm run mcp

api-inspect:
	cd api && npm run inspect

api-chat:
	cd api && npm run -s chat

# Calls the real model (not part of verify). EVAL_RUNS=3 repeats each case.
api-eval:
	cd api && npm run -s eval

api-serve:
	cd api && npm run -s serve

# Run before each commit; read-only except the git-ignored index.
verify: api-lint api-check api-test api-index
