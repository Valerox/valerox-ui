.DEFAULT_GOAL := help
.PHONY: help install dev build test lint lint-fix typecheck sync-tokens release nextcloud nextcloud-build nextcloud-reset

# release: new version, e.g. make release VERSION=1.1.0
VERSION ?=
# nextcloud: SSH alias of the host running Nextcloud AIO
TARGET ?= pi

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

install: ## Install dependencies and generate playground types
	npm ci
	npm run dev:prepare

dev: ## Start the playground on :3000
	npm run dev

build: ## Production build of the playground (checks that the layer builds)
	npm run build

test: typecheck build ## Typecheck and build the playground

lint: ## Run ESLint
	npm run lint

lint-fix: ## Run ESLint and fix what can be fixed
	npm run lint:fix

typecheck: ## Typecheck layer + playground (vue-tsc)
	npm run typecheck

sync-tokens: ## Copy design/tokens.css to app/assets/css/tokens.css
	./scripts/sync-tokens.sh

release: ## Tag a new version and push it (make release VERSION=x.y.z)
	@test -n "$(VERSION)" || { echo "usage: make release VERSION=x.y.z"; exit 1; }
	npm version $(VERSION) -m "chore: release v%s"
	git push --follow-tags

nextcloud-build: ## Build the Nextcloud CSS (integrations/nextcloud/dist/custom.css)
	node integrations/nextcloud/build.mjs

nextcloud: ## Apply the design to Nextcloud AIO on TARGET (default pi)
	./integrations/nextcloud/apply.sh $(TARGET)

nextcloud-reset: ## Remove the design from Nextcloud on TARGET again
	./integrations/nextcloud/reset.sh $(TARGET)
