# Contributing to Terraform Workshop Labs

Thank you for your interest in contributing to the Terraform Workshop Labs! This document provides guidelines and instructions for contributing.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Lab Structure Guidelines](#lab-structure-guidelines)
- [Coding Standards](#coding-standards)
- [Submission Process](#submission-process)
- [Testing](#testing)

## 🤝 Code of Conduct

This project follows a Code of Conduct that all contributors are expected to adhere to:

- Be respectful and inclusive
- Welcome newcomers and help them learn
- Focus on what's best for the community
- Show empathy towards others

## 🎯 How Can I Contribute?

### Reporting Bugs

Before submitting a bug report:
1. Check existing issues to avoid duplicates
2. Use the bug report template
3. Include reproduction steps
4. Provide Terraform and provider versions

### Suggesting Enhancements

Enhancement suggestions are welcome! Please:
1. Check if the suggestion already exists
2. Clearly describe the enhancement
3. Explain why it would be useful
4. Provide examples if possible

### Creating New Labs

New labs are always welcome! Follow these guidelines:

1. **Choose appropriate difficulty level** - Beginner, Intermediate, or Advanced
2. **Follow the standard structure** - See Lab Structure Guidelines below
3. **Test thoroughly** - Ensure labs work across regions/zones
4. **Document clearly** - Include objectives, prerequisites, and cleanup steps

### Improving Documentation

Documentation improvements include:
- Fixing typos and grammar
- Adding clarifications
- Updating outdated information
- Adding diagrams and examples

## 📁 Lab Structure Guidelines

Each lab must follow this structure:

```
lab-name/
├── README.md              # Lab instructions
├── main.tf               # Main Terraform configuration
├── variables.tf          # Input variables
├── outputs.tf            # Output values
├── terraform.tfvars.example  # Example values
├── diagrams/             # Architecture diagrams (optional)
└── solution/             # Complete solution (optional)
    ├── main.tf
    ├── variables.tf
    └── outputs.tf
```

### README.md Template

Each lab README should include:

```markdown
# Lab X: [Lab Name]

## Objectives
- Objective 1
- Objective 2
- Objective 3

## Prerequisites
- Prerequisite 1
- Prerequisite 2

## Architecture
[Brief description or diagram]

## Estimated Time
X minutes

## Cost Estimate
$X.XX per hour (approximate)

## Instructions

### Step 1: [Step Name]
[Detailed instructions]

### Step 2: [Step Name]
[Detailed instructions]

## Validation
How to verify the lab is working correctly

## Cleanup
```bash
terraform destroy
```

## Learning Resources
- [Resource 1](url)
- [Resource 2](url)

## Troubleshooting
Common issues and solutions
```

## 💻 Coding Standards

### Terraform Best Practices

1. **Naming Conventions**
   - Use lowercase with hyphens for resource names
   - Use descriptive names: `web-server` not `ws1`
   - Prefix resources with project/lab name when appropriate

2. **Variable Naming**
   ```hcl
   # Good
   variable "instance_type" {
     description = "EC2 instance type"
     type        = string
     default     = "t2.micro"
   }

   # Bad
   variable "type" {
     type    = string
     default = "t2.micro"
   }
   ```

3. **Use Variables for Flexibility**
   - Avoid hardcoding values
   - Provide sensible defaults
   - Use validation when appropriate

4. **Documentation**
   - Add descriptions to all variables
   - Comment complex logic
   - Include examples

5. **Outputs**
   - Output useful information for users
   - Add descriptions to outputs
   - Use sensitive = true for secrets

6. **Security**
   - Never commit credentials
   - Use data sources for secrets when possible
   - Follow least privilege principle
   - Enable encryption by default

7. **Tags**
   ```hcl
   tags = {
     Project     = "terraform-workshop"
     Lab         = "lab-name"
     Environment = "learning"
     ManagedBy   = "terraform"
   }
   ```

### Code Formatting

- Run `terraform fmt` before committing
- Use 2 spaces for indentation
- Keep line length reasonable (<120 characters)
- Group resources logically

### Example Structure

```hcl
# main.tf
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "${var.project_name}-vpc"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

# Subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name        = "${var.project_name}-public-subnet"
    Project     = var.project_name
    Environment = var.environment
    Type        = "public"
    ManagedBy   = "terraform"
  }
}
```

## 🔄 Submission Process

1. **Fork the Repository**
   ```bash
   # Fork via GitHub UI, then:
   git clone https://github.com/YOUR-USERNAME/Terraform-Workshop-Labs.git
   cd Terraform-Workshop-Labs
   ```

2. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bug-fix
   # or
   git checkout -b lab/new-lab-name
   ```

3. **Make Your Changes**
   - Follow the guidelines above
   - Test thoroughly
   - Update documentation

4. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "feat: add new lab for AWS Lambda"
   ```

   Use conventional commits:
   - `feat:` - New feature or lab
   - `fix:` - Bug fix
   - `docs:` - Documentation changes
   - `refactor:` - Code refactoring
   - `test:` - Adding tests
   - `chore:` - Maintenance tasks

5. **Push to Your Fork**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your branch
   - Fill in the PR template
   - Link related issues

## ✅ Testing

Before submitting, ensure:

1. **Terraform Validation**
   ```bash
   terraform init
   terraform validate
   terraform fmt -check
   ```

2. **Plan Succeeds**
   ```bash
   terraform plan
   ```

3. **Apply/Destroy Works**
   ```bash
   terraform apply -auto-approve
   # Test functionality
   terraform destroy -auto-approve
   ```

4. **Documentation is Complete**
   - README is clear and accurate
   - All steps are documented
   - Prerequisites are listed

5. **No Sensitive Data**
   - No credentials committed
   - .gitignore is properly configured
   - Example variables only

## 📝 Pull Request Checklist

- [ ] Code follows style guidelines
- [ ] `terraform fmt` has been run
- [ ] `terraform validate` passes
- [ ] Lab has been tested end-to-end
- [ ] Documentation is complete
- [ ] No sensitive data included
- [ ] Commit messages follow convention
- [ ] PR description is clear

## 🎓 Learning Resources

### Terraform
- [Terraform Documentation](https://www.terraform.io/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)
- [HashiCorp Learn](https://learn.hashicorp.com/terraform)

### Cloud Providers
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [GCP Provider Documentation](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

## ❓ Questions?

- Open a [Discussion](https://github.com/UNC-GDSC/Terraform-Workshop-Labs/discussions)
- Check existing [Issues](https://github.com/UNC-GDSC/Terraform-Workshop-Labs/issues)
- Contact maintainers

Thank you for contributing to make infrastructure learning better for everyone! 🚀
