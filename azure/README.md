# Azure Infrastructure Labs

Comprehensive hands-on labs for learning Infrastructure as Code on Microsoft Azure using Terraform.

## 🎯 Overview

These labs cover Azure-specific services and enterprise patterns, from basic Virtual Machines to advanced landing zone architectures.

## 📋 Prerequisites

### Required
- Azure Account ([Free Account](https://azure.microsoft.com/free/))
- Azure CLI installed and configured
- Terraform >= 1.0

### Setup Azure Credentials

```bash
# Install Azure CLI
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# Login to Azure
az login

# Set subscription
az account set --subscription "YOUR_SUBSCRIPTION_ID"

# Create service principal for Terraform
az ad sp create-for-rbac --name "terraform-sp" --role="Contributor" \
  --scopes="/subscriptions/YOUR_SUBSCRIPTION_ID"
```

### Configure Environment Variables
```bash
export ARM_CLIENT_ID="<service-principal-app-id>"
export ARM_CLIENT_SECRET="<service-principal-password>"
export ARM_SUBSCRIPTION_ID="<subscription-id>"
export ARM_TENANT_ID="<tenant-id>"
```

## 🚀 Lab Paths

### 🌱 Beginner Labs

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [First Virtual Machine](./labs/01-beginner/lab1-first-vm) | VM, NSG, Public IP |
| **Lab 2** | [Storage Website](./labs/01-beginner/lab2-storage-website) | Storage Account, Static Website |
| **Lab 3** | [Virtual Network](./labs/01-beginner/lab3-virtual-network) | VNet, Subnets, NSG |

### 🔧 Intermediate Labs

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [App Service](./labs/02-intermediate/lab1-app-service) | PaaS, App Service Plan |
| **Lab 2** | [AKS Basics](./labs/02-intermediate/lab2-aks-basics) | Kubernetes, AKS |

### 🏗️ Advanced Labs

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [Hub-Spoke Topology](./labs/03-advanced/lab1-hub-spoke) | VNet Peering, Azure Firewall |
| **Lab 2** | [Landing Zone](./labs/03-advanced/lab2-landing-zone) | Enterprise Architecture |

## 💰 Cost Management

- Use B-series VMs for dev/test
- Deallocate VMs when not in use
- Use Azure Cost Management
- Set up budget alerts

```bash
az consumption budget create \
  --amount 50 \
  --budget-name "TerraformLabBudget" \
  --time-grain monthly \
  --start-date $(date +%Y-%m-01) \
  --end-date $(date -d "+1 year" +%Y-%m-01)
```

## 📚 Additional Resources

- [Azure Terraform Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Architecture Center](https://docs.microsoft.com/en-us/azure/architecture/)
- [Azure Pricing Calculator](https://azure.microsoft.com/pricing/calculator/)

Happy Learning! 🚀
