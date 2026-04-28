PORT ?= 5173
HOST ?= 0.0.0.0

.SILENT

# Development
start:
	@echo "Starting UI dev server on http://$(HOST):$(PORT)..."
	@npm run dev -- --host $(HOST) --port $(PORT)

# Build
build:
	@echo "Building for production..."
	@npm run build

preview: build
	@echo "Previewing production build..."
	@npm run preview

# Testing
test:
	@echo "Running tests..."
	@npm run test

test-watch:
	@echo "Running tests in watch mode..."
	@npm run test -- --watch

# Linting
lint:
	@echo "Running ESLint..."
	@npm run lint

lint-fix:
	@echo "Fixing lint issues..."
	@npm run lint -- --fix

# Type checking
type-check:
	@echo "Checking TypeScript types..."
	@npx tsc --noEmit

# Validation (lint + types)
validate: lint type-check
	@echo "Validation complete!"

# Cleanup
clean:
	@echo "Cleaning build artifacts..."
	@rm -rf dist/ build/
	@echo "Artifacts cleaned."

# Deploy (rsync to web server)
deploy: build
	@echo "Deploying to web server..."
	@rsync -avzru --delete dist/ $(DEPLOY_USER)@$(DEPLOY_HOST):$(DEPLOY_PATH)
	@echo "Deployment complete!"

# Generate API types from OpenAPI schema
generate-types:
	@echo "Generating TypeScript types from OpenAPI schema..."
	@npm run generate:types
