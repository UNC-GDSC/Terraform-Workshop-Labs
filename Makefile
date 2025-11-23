.PHONY: help init validate format security test clean install-tools

# Variables
TF_VERSION := 1.6.0
CLOUD_PROVIDER ?= aws
LAB_LEVEL ?= 01-beginner
LAB_NAME ?= lab1-first-ec2

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install-tools: ## Install required tools (Terraform, tflint, tfsec, etc.)
	@echo "Installing required tools..."
	@./scripts/install-tools.sh

setup: install-tools ## Complete setup including tools and pre-commit hooks
	@echo "Setting up pre-commit hooks..."
	@pre-commit install
	@echo "Setup complete!"

init: ## Initialize Terraform for a specific lab
	@echo "Initializing $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME)..."
	@cd $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME) && terraform init

validate: ## Validate Terraform configuration
	@echo "Validating Terraform configurations..."
	@./scripts/validate-all.sh

validate-lab: ## Validate a specific lab
	@echo "Validating $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME)..."
	@cd $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME) && \
		terraform init -backend=false && \
		terraform validate

format: ## Format all Terraform files
	@echo "Formatting Terraform files..."
	@terraform fmt -recursive .

format-check: ## Check if Terraform files are formatted correctly
	@echo "Checking Terraform formatting..."
	@terraform fmt -check -recursive .

security: ## Run security scans on Terraform code
	@echo "Running security scans..."
	@./scripts/security-scan.sh

security-lab: ## Run security scan on a specific lab
	@echo "Scanning $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME)..."
	@cd $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME) && \
		tfsec . && \
		checkov -d .

lint: ## Lint Terraform code
	@echo "Linting Terraform code..."
	@./scripts/lint-all.sh

test: ## Run all tests
	@echo "Running tests..."
	@./scripts/test-all.sh

test-lab: ## Test a specific lab
	@echo "Testing $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME)..."
	@cd $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME) && \
		terraform init -backend=false && \
		terraform validate && \
		terraform plan

docs: ## Generate documentation
	@echo "Generating documentation..."
	@./scripts/generate-docs.sh

docs-lab: ## Generate documentation for a specific lab
	@echo "Generating docs for $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME)..."
	@cd $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME) && \
		terraform-docs markdown table --output-file README.md --output-mode inject .

clean: ## Clean up Terraform files
	@echo "Cleaning up Terraform files..."
	@find . -type d -name ".terraform" -exec rm -rf {} + 2>/dev/null || true
	@find . -type f -name "terraform.tfstate*" -exec rm -f {} + 2>/dev/null || true
	@find . -type f -name ".terraform.lock.hcl" -exec rm -f {} + 2>/dev/null || true
	@echo "Cleanup complete!"

pre-commit: ## Run pre-commit hooks on all files
	@echo "Running pre-commit hooks..."
	@pre-commit run --all-files

cost-estimate: ## Estimate costs for all labs
	@echo "Estimating costs..."
	@./scripts/cost-estimate.sh

cost-estimate-lab: ## Estimate cost for a specific lab
	@echo "Estimating cost for $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME)..."
	@cd $(CLOUD_PROVIDER)/labs/$(LAB_LEVEL)/$(LAB_NAME) && \
		terraform init -backend=false && \
		infracost breakdown --path .

check-all: format-check validate security lint ## Run all checks
	@echo "All checks passed!"

ci: format-check validate security docs ## Run CI pipeline locally
	@echo "CI pipeline complete!"

# Lab shortcuts
aws-lab1: ## Quick access to AWS Lab 1
	@$(MAKE) CLOUD_PROVIDER=aws LAB_LEVEL=01-beginner LAB_NAME=lab1-first-ec2 validate-lab

gcp-lab1: ## Quick access to GCP Lab 1
	@$(MAKE) CLOUD_PROVIDER=gcp LAB_LEVEL=01-beginner LAB_NAME=lab1-first-vm validate-lab

azure-lab1: ## Quick access to Azure Lab 1
	@$(MAKE) CLOUD_PROVIDER=azure LAB_LEVEL=01-beginner LAB_NAME=lab1-first-vm validate-lab

# Example usage
example: ## Show example usage
	@echo "Examples:"
	@echo "  make validate                                    # Validate all labs"
	@echo "  make validate-lab CLOUD_PROVIDER=aws LAB_NAME=lab1-first-ec2"
	@echo "  make test-lab CLOUD_PROVIDER=gcp LAB_NAME=lab1-first-vm"
	@echo "  make security-lab CLOUD_PROVIDER=azure LAB_NAME=lab1-first-vm"
	@echo "  make aws-lab1                                    # Quick AWS Lab 1 validation"
