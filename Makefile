.PHONY: all build deps help test validate version

help: ## Show this help.
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {sub("\\\\n",sprintf("\n%22c"," "), $$2);printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

all: validate ## Run validation checks

build: ## Build the pinned imgbuild CLI locally
	go build -o imgbuild github.com/bcomnes/imgbuild

deps: ## Tidy module dependencies
	go mod tidy

validate: ## Validate all image configs, host overlays, and scripts
	./scripts/validate-images.sh

test: validate ## Run validation tests

version: ## Run goversion. Usage: make version bump="patch" [files="-file=README.md"]
	@if [ -z "$(bump)" ]; then \
		echo "Error: You must provide a bump argument, e.g. bump=\"patch\"" >&2; \
		exit 1; \
	fi
	go tool github.com/bcomnes/goversion/v2 $(files) $(bump)
