PORT ?= 8080

.PHONY: serve api-install api-test api-check api-index api-search

serve:
	python3 -m http.server $(PORT) -d web

api-install:
	cd api && npm ci

api-test:
	cd api && npm test

api-check:
	cd api && npm run check

api-index:
	cd api && npm run index

api-search:
	cd api && npm run -s search -- "$(q)"
