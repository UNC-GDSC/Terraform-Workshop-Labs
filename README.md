# Infrastructure as Code (IaC) Workshop Labs

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Terraform](https://img.shields.io/badge/Terraform-1.0+-623CE4?logo=terraform)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazon-aws)](https://aws.amazon.com/)
[![GCP](https://img.shields.io/badge/GCP-Cloud-4285F4?logo=google-cloud)](https://cloud.google.com/)
[![Azure](https://img.shields.io/badge/Azure-Cloud-0078D4?logo=microsoft-azure)](https://azure.microsoft.com/)

Comprehensive hands-on Infrastructure as Code labs covering AWS, GCP, and Azure. These labs are designed to take you from beginner to advanced levels with production-ready examples and best practices.

## 🎯 Overview

This workshop provides practical, hands-on experience with Infrastructure as Code using Terraform across the three major cloud providers. Each lab is self-contained with clear objectives, instructions, and solutions.

## 📚 Table of Contents

- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Lab Structure](#lab-structure)
- [AWS Labs](#aws-labs)
- [GCP Labs](#gcp-labs)
- [Azure Labs](#azure-labs)
- [Best Practices](#best-practices)
- [Contributing](#contributing)
- [Troubleshooting](#troubleshooting)

## 🔧 Prerequisites

### Required Tools

- **Terraform** >= 1.0 ([Install Guide](https://learn.hashicorp.com/tutorials/terraform/install-cli))
- **Git** ([Install Guide](https://git-scm.com/book/en/v2/Getting-Started-Installing-Git))
- **Code Editor** (VS Code, IntelliJ, etc.)

### Cloud Provider Accounts

- **AWS Account** with IAM user/role ([AWS Free Tier](https://aws.amazon.com/free/))
- **GCP Account** with project ([GCP Free Tier](https://cloud.google.com/free))
- **Azure Account** with subscription ([Azure Free Account](https://azure.microsoft.com/free/))

### Cloud CLIs (Optional but Recommended)

- **AWS CLI** ([Install Guide](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html))
- **gcloud CLI** ([Install Guide](https://cloud.google.com/sdk/docs/install))
- **Azure CLI** ([Install Guide](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli))

## 🚀 Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/UNC-GDSC/Terraform-Workshop-Labs.git
   cd Terraform-Workshop-Labs
   ```

2. **Choose your cloud provider and lab**
   ```bash
   cd aws/labs/01-beginner/lab1-first-ec2
   # or
   cd gcp/labs/01-beginner/lab1-first-vm
   # or
   cd azure/labs/01-beginner/lab1-first-vm
   ```

3. **Follow the lab README**
   ```bash
   cat README.md
   ```

4. **Initialize and apply**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

5. **Clean up resources**
   ```bash
   terraform destroy
   ```

## 📁 Lab Structure

Each cloud provider follows a consistent structure:

```
{cloud-provider}/
├── labs/
│   ├── 01-beginner/       # Foundational concepts
│   ├── 02-intermediate/   # Real-world scenarios
│   └── 03-advanced/       # Complex architectures
├── modules/               # Reusable Terraform modules
├── examples/             # Quick reference examples
└── README.md            # Provider-specific guide
```

Each lab contains:
- `README.md` - Lab objectives, instructions, and learning outcomes
- `main.tf` - Main Terraform configuration
- `variables.tf` - Input variables
- `outputs.tf` - Output values
- `terraform.tfvars.example` - Example variable values
- `solution/` - Complete working solution (optional)

## ☁️ AWS Labs

### Beginner Level
1. **First EC2 Instance** - Deploy your first virtual machine
2. **S3 Static Website** - Host a static website on S3
3. **VPC Basics** - Create a custom VPC with subnets
4. **RDS Database** - Deploy a managed database
5. **IAM Users & Policies** - Manage users and permissions

### Intermediate Level
1. **Multi-Tier Web App** - Load balancer, EC2, and RDS
2. **Auto Scaling Group** - Dynamic scaling based on load
3. **Lambda & API Gateway** - Serverless REST API
4. **ECS Fargate** - Containerized application
5. **CloudFront CDN** - Global content delivery

### Advanced Level
1. **Multi-Region Architecture** - High availability across regions
2. **EKS Cluster** - Kubernetes on AWS
3. **CI/CD Pipeline** - CodePipeline with infrastructure deployment
4. **Secure Enterprise VPC** - Transit Gateway, VPN, and PrivateLink
5. **Disaster Recovery** - Automated backup and recovery

[➡️ View AWS Labs](./aws/README.md)

## ☁️ GCP Labs

### Beginner Level
1. **First Compute Instance** - Deploy your first VM
2. **Cloud Storage Website** - Host a static website
3. **VPC Network** - Create custom networks
4. **Cloud SQL** - Managed PostgreSQL database
5. **IAM & Service Accounts** - Access management

### Intermediate Level
1. **Load Balanced Web App** - GCE with load balancing
2. **Cloud Run** - Serverless containers
3. **Cloud Functions** - Event-driven functions
4. **GKE Autopilot** - Managed Kubernetes cluster
5. **Cloud CDN** - Content delivery network

### Advanced Level
1. **Multi-Region Setup** - Global load balancing
2. **GKE Production Cluster** - Production-ready Kubernetes
3. **Cloud Build CI/CD** - Automated deployment pipeline
4. **Shared VPC** - Enterprise network architecture
5. **High Availability** - Multi-zone, multi-region setup

[➡️ View GCP Labs](./gcp/README.md)

## ☁️ Azure Labs

### Beginner Level
1. **First Virtual Machine** - Deploy your first VM
2. **Storage Account Website** - Static website hosting
3. **Virtual Network** - Create VNet and subnets
4. **Azure SQL Database** - Managed database service
5. **RBAC & Managed Identities** - Access control

### Intermediate Level
1. **App Service Web App** - PaaS web application
2. **VM Scale Sets** - Auto-scaling VMs
3. **Azure Functions** - Serverless compute
4. **AKS Cluster** - Managed Kubernetes
5. **Front Door** - Global routing and CDN

### Advanced Level
1. **Hub-Spoke Topology** - Enterprise network design
2. **AKS Production Cluster** - Production Kubernetes setup
3. **Azure DevOps Pipeline** - Infrastructure CI/CD
4. **Multi-Region Active-Active** - Global high availability
5. **Landing Zone** - Enterprise-scale architecture

[➡️ View Azure Labs](./azure/README.md)

## 🏆 Best Practices

All labs follow infrastructure as code best practices:

- ✅ **Modular Design** - Reusable, composable modules
- ✅ **Version Control** - All infrastructure as code
- ✅ **State Management** - Remote state with locking
- ✅ **Security First** - Least privilege, encryption, secrets management
- ✅ **Documentation** - Clear, comprehensive docs
- ✅ **Cost Optimization** - Right-sizing and tagging
- ✅ **Testing** - Validation and automated testing
- ✅ **CI/CD Integration** - Automated deployment pipelines

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guide](CONTRIBUTING.md) for details.

### How to Contribute

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-lab`)
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 🐛 Troubleshooting

### Common Issues

**Authentication Errors**
- Ensure cloud CLI is configured correctly
- Check credentials and permissions
- Verify environment variables

**Resource Limits**
- Check cloud provider quotas
- Use smaller instance types for labs
- Clean up unused resources

**State Lock Issues**
- Ensure only one Terraform operation runs at a time
- Use remote state with locking for teams

**Version Conflicts**
- Use consistent Terraform versions
- Check provider version constraints

### Getting Help

- 📖 Check lab-specific README files
- 🔍 Search [Issues](https://github.com/UNC-GDSC/Terraform-Workshop-Labs/issues)
- 💬 Ask questions in [Discussions](https://github.com/UNC-GDSC/Terraform-Workshop-Labs/discussions)
- 🐛 Report bugs via [Issues](https://github.com/UNC-GDSC/Terraform-Workshop-Labs/issues/new)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- HashiCorp Terraform Team
- AWS, GCP, and Azure communities
- All contributors to this project

## 🔗 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)
- [GCP Best Practices](https://cloud.google.com/docs/enterprise/best-practices-for-enterprise-organizations)
- [Azure Architecture Center](https://docs.microsoft.com/en-us/azure/architecture/)

---

**Happy Learning! 🚀**
