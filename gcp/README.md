# GCP Infrastructure Labs

Comprehensive hands-on labs for learning Infrastructure as Code on Google Cloud Platform using Terraform.

## 🎯 Overview

These labs cover GCP-specific services and best practices, from basic Compute Engine instances to advanced GKE clusters and multi-region deployments.

## 📋 Prerequisites

### Required
- GCP Account ([Free Trial](https://cloud.google.com/free))
- gcloud CLI installed and configured
- Terraform >= 1.0

### Setup GCP Credentials

```bash
# Install gcloud CLI
curl https://sdk.cloud.google.com | bash
exec -l $SHELL

# Initialize and login
gcloud init
gcloud auth application-default login

# Set project
gcloud config set project YOUR_PROJECT_ID
```

### Enable Required APIs
```bash
gcloud services enable compute.googleapis.com
gcloud services enable container.googleapis.com
gcloud services enable run.googleapis.com
gcloud services enable sql-component.googleapis.com
```

## 🚀 Lab Paths

### 🌱 Beginner Labs

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [First Compute Instance](./labs/01-beginner/lab1-first-vm) | GCE, Firewall Rules, SSH |
| **Lab 2** | [Cloud Storage Website](./labs/01-beginner/lab2-cloud-storage) | GCS, IAM, Static Hosting |
| **Lab 3** | [VPC Network](./labs/01-beginner/lab3-vpc-network) | VPC, Subnets, Cloud Router |

### 🔧 Intermediate Labs

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [Load Balanced Web App](./labs/02-intermediate/lab1-load-balanced-app) | Load Balancer, MIG, Health Checks |
| **Lab 2** | [Cloud Run](./labs/02-intermediate/lab2-cloud-run) | Serverless, Containers, Cloud Run |

### 🏗️ Advanced Labs

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [GKE Cluster](./labs/03-advanced/lab1-gke-cluster) | Kubernetes, GKE, Workload Identity |
| **Lab 2** | [Multi-Region Setup](./labs/03-advanced/lab2-multi-region) | Global Load Balancing, CDN |

## 💰 Cost Management

- Use free tier resources when possible
- Delete resources immediately after labs
- Use preemptible instances for testing
- Set up billing alerts

```bash
gcloud alpha billing budgets create \
  --billing-account=BILLING_ACCOUNT_ID \
  --display-name="Lab Budget" \
  --budget-amount=50 \
  --threshold-rule=percent=50
```

## 📚 Additional Resources

- [GCP Terraform Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [GCP Architecture Center](https://cloud.google.com/architecture)
- [GCP Free Tier](https://cloud.google.com/free)

Happy Learning! 🚀
