.PHONY: help run build clean test stop install

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## Install dependencies
	./gradlew build --no-daemon

run: ## Run the Spring Boot application
	./gradlew bootRun

build: ## Build the  application
	./gradlew build

clean: ## Clean build artifacts
	./gradlew clean

test: ## Run tests
	./gradlew test

stop: ## Stop all Gradle daemons
	./gradlew --stop
	pkill -f GradleDaemon || true

fresh-run: stop ## Stop daemons and run fresh
	./gradlew bootRun

