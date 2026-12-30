.PHONY: help setup teardown build test test-file lint lint-fix typecheck

help:
	@printf '%s\n' \
	  'make setup           Install locked dependencies (Node.js ^22.13.0 or >=24, npm, MODE=deps is equivalent)' \
	  'make teardown        Report cleanup status and keep local dependencies' \
	  'make build           Bundle the CLI' \
	  'make test            Build and run all tests' \
	  'make test-file FILE=src/__tests__/index.test.ts  Build and run one test file' \
	  'make lint            Check code style' \
	  'make lint-fix        Apply ESLint fixes' \
	  'make typecheck       Check TypeScript types'

setup:
	npm ci --engine-strict --include=dev || { echo 'Check Node.js ^22.13.0 or >=24 and npm, then retry make setup' >&2; exit 1; }

teardown:
	@echo 'No services or scoped configuration to clean up.'

build:
	npm run build

test: build
	npm test

test-file:
	@case "$$FILE" in \
	  src/__tests__/*.test.ts|src/*/__tests__/*.test.ts) test -f "$$FILE" ;; \
	  *) false ;; \
	esac || { echo 'Usage: make test-file FILE=src/__tests__/index.test.ts' >&2; exit 1; }
	npm run build
	npm test -- "$$FILE"

lint:
	npm run lint

lint-fix:
	npm run lint:fix

typecheck:
	npm run typecheck
