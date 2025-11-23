# Architecture Patterns & Best Practices

## 📐 Repository Structure

```
Terraform-Workshop-Labs/
├── .github/                      # GitHub-specific files
│   ├── workflows/               # CI/CD pipelines
│   ├── ISSUE_TEMPLATE/          # Issue templates
│   └── PULL_REQUEST_TEMPLATE.md
├── aws/                         # AWS labs
│   ├── labs/
│   │   ├── 01-beginner/        # Foundational concepts
│   │   ├── 02-intermediate/    # Real-world scenarios
│   │   └── 03-advanced/        # Production patterns
│   ├── modules/                # Reusable modules
│   └── examples/               # Quick reference
├── gcp/                         # GCP labs (same structure)
├── azure/                       # Azure labs (same structure)
├── scripts/                     # Automation scripts
├── docs/                        # Additional documentation
└── Makefile                    # Common operations
```

## 🏗️ Architecture Patterns

### 1. Single-Tier Architecture (Beginner)

```
┌─────────────────────────────────┐
│  Internet                       │
└────────────┬────────────────────┘
             │
        ┌────▼─────┐
        │   ALB    │
        └────┬─────┘
             │
     ┌───────▼────────┐
     │  Web Server    │
     │  (Public IP)   │
     └────────────────┘
```

**Use Cases:**
- Learning and development
- Simple web applications
- Static websites

**AWS Implementation:**
- EC2 in public subnet
- Security group for HTTP/HTTPS
- Elastic IP (optional)

### 2. Two-Tier Architecture (Intermediate)

```
┌────────────────────────────────────┐
│  Internet                          │
└──────────┬─────────────────────────┘
           │
    ┌──────▼──────┐
    │     ALB     │
    └──────┬──────┘
           │
    ┌──────▼──────────┐
    │  Web Tier       │
    │  (Private)      │
    │  - Auto Scaling │
    └──────┬──────────┘
           │
    ┌──────▼──────────┐
    │  Database Tier  │
    │  (Private)      │
    │  - RDS Multi-AZ │
    └─────────────────┘
```

**Use Cases:**
- Production web applications
- E-commerce platforms
- Content management systems

**Components:**
- Load balancer in public subnet
- Application servers in private subnet
- Database in private subnet
- NAT Gateway for outbound traffic

### 3. Three-Tier Architecture (Advanced)

```
┌───────────────────────────────────────┐
│  Internet                             │
└──────────┬────────────────────────────┘
           │
    ┌──────▼──────┐
    │  CloudFront │
    │    (CDN)    │
    └──────┬──────┘
           │
    ┌──────▼──────┐
    │     ALB     │
    └──────┬──────┘
           │
    ┌──────▼──────────────┐
    │  Presentation Tier  │
    │  (Web Servers)      │
    └──────┬──────────────┘
           │
    ┌──────▼──────────────┐
    │  Application Tier   │
    │  (App Servers)      │
    └──────┬──────────────┘
           │
    ┌──────▼──────────────┐
    │     Data Tier       │
    │  (RDS + ElastiCache)│
    └─────────────────────┘
```

**Use Cases:**
- Enterprise applications
- High-traffic websites
- SaaS platforms

**Components:**
- CDN for static content
- Separate web and app tiers
- Caching layer
- Database cluster

### 4. Microservices Architecture

```
┌────────────────────────────────────────┐
│  Internet                              │
└──────────┬─────────────────────────────┘
           │
    ┌──────▼──────────┐
    │  API Gateway    │
    └──────┬──────────┘
           │
    ┌──────▼─────────────────────────────┐
    │  Container Orchestration (EKS)     │
    │  ┌────────┐ ┌────────┐ ┌────────┐ │
    │  │Service │ │Service │ │Service │ │
    │  │   A    │ │   B    │ │   C    │ │
    │  └────┬───┘ └────┬───┘ └────┬───┘ │
    └───────┼──────────┼──────────┼─────┘
            │          │          │
    ┌───────▼──────────▼──────────▼─────┐
    │  Data Layer (Multi-DB)             │
    │  - RDS  - DynamoDB  - ElastiCache  │
    └────────────────────────────────────┘
```

**Use Cases:**
- Large-scale applications
- Independent team deployments
- Polyglot architecture

### 5. Multi-Region Architecture

```
┌────────────────────────────────────────────┐
│  Route53 (Global DNS)                      │
└──────┬─────────────────────────┬───────────┘
       │                         │
┌──────▼──────────┐      ┌──────▼──────────┐
│  Region 1       │      │  Region 2       │
│  (us-east-1)    │      │  (eu-west-1)    │
│                 │      │                 │
│  ┌───────────┐  │      │  ┌───────────┐  │
│  │ Full Stack│  │◄────►│  │ Full Stack│  │
│  │ Deployment│  │      │  │ Deployment│  │
│  └─────┬─────┘  │      │  └─────┬─────┘  │
│        │        │      │        │        │
│  ┌─────▼─────┐  │      │  ┌─────▼─────┐  │
│  │  RDS      │◄─┼──────┼─►│  RDS      │  │
│  │ (Primary) │  │      │  │ (Replica) │  │
│  └───────────┘  │      │  └───────────┘  │
└─────────────────┘      └─────────────────┘
```

**Use Cases:**
- Global applications
- Disaster recovery
- Low-latency requirements

## 📋 Terraform Best Practices

### Module Structure

```hcl
module/
├── main.tf          # Main resources
├── variables.tf     # Input variables
├── outputs.tf       # Output values
├── versions.tf      # Provider versions
├── README.md        # Documentation
└── examples/        # Usage examples
    └── basic/
        ├── main.tf
        └── variables.tf
```

### Variable Naming Conventions

```hcl
# Good
variable "vpc_cidr_block" {}
variable "instance_type" {}
variable "enable_monitoring" {}

# Bad
variable "cidr" {}      # Too vague
variable "type" {}      # Too generic
variable "flag" {}      # Unclear purpose
```

### Resource Naming

```hcl
# Pattern: <project>-<environment>-<resource-type>-<description>

resource "aws_instance" "web" {
  tags = {
    Name = "${var.project_name}-${var.environment}-web-server"
  }
}

# Examples:
# myapp-prod-web-server
# myapp-staging-db-primary
# myapp-dev-cache-redis
```

### State Management

```hcl
# Remote state configuration
terraform {
  backend "s3" {
    bucket         = "myapp-terraform-state"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock"
  }
}
```

### Module Usage

```hcl
# Use modules for reusability
module "vpc" {
  source = "../../modules/vpc"

  name                 = "production"
  vpc_cidr            = "10.0.0.0/16"
  availability_zones  = ["us-east-1a", "us-east-1b", "us-east-1c"]

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}

# Reference module outputs
resource "aws_instance" "web" {
  subnet_id = module.vpc.public_subnet_ids[0]
}
```

## 🔒 Security Architecture

### Network Segmentation

```
┌─────────────────────────────────────────┐
│  VPC (10.0.0.0/16)                      │
│                                         │
│  ┌─────────────────────────────────┐   │
│  │  Public Subnet (10.0.1.0/24)    │   │
│  │  - ALB                           │   │
│  │  - NAT Gateway                   │   │
│  │  - Bastion Host                  │   │
│  └──────────────┬──────────────────┘   │
│                 │                       │
│  ┌──────────────▼──────────────────┐   │
│  │  Private Subnet (10.0.10.0/24)  │   │
│  │  - Application Servers           │   │
│  │  - Container Orchestration       │   │
│  └──────────────┬──────────────────┘   │
│                 │                       │
│  ┌──────────────▼──────────────────┐   │
│  │  Database Subnet (10.0.20.0/24) │   │
│  │  - RDS Instances                 │   │
│  │  - ElastiCache                   │   │
│  │  - No Internet Access            │   │
│  └─────────────────────────────────┘   │
└─────────────────────────────────────────┘
```

### Security Layers

1. **Network Layer**
   - VPC isolation
   - Security groups (stateful)
   - Network ACLs (stateless)
   - Private subnets for sensitive resources

2. **Compute Layer**
   - IMDSv2 for EC2 metadata
   - Encrypted EBS volumes
   - Systems Manager for access (no SSH keys)
   - Container image scanning

3. **Data Layer**
   - Encryption at rest (RDS, S3, EBS)
   - Encryption in transit (TLS/SSL)
   - Automated backups
   - Point-in-time recovery

4. **Application Layer**
   - WAF rules
   - API authentication
   - Rate limiting
   - Input validation

## 📊 Monitoring & Observability

```
┌────────────────────────────────────────┐
│  Application Infrastructure            │
└──────────┬─────────────────────────────┘
           │
    ┌──────▼──────────────────────────┐
    │  CloudWatch / Monitoring        │
    │  - Metrics                      │
    │  - Logs                         │
    │  - Traces                       │
    └──────┬──────────────────────────┘
           │
    ┌──────▼──────────────────────────┐
    │  Alerting & Notifications       │
    │  - SNS Topics                   │
    │  - PagerDuty                    │
    │  - Slack                        │
    └──────┬──────────────────────────┘
           │
    ┌──────▼──────────────────────────┐
    │  Dashboards & Visualization     │
    │  - CloudWatch Dashboards        │
    │  - Grafana                      │
    └─────────────────────────────────┘
```

## 🚀 Deployment Patterns

### Blue-Green Deployment

```hcl
# Create new environment (green)
module "green_environment" {
  source = "./modules/app"
  version = "v2.0.0"
  weight  = 0  # No traffic initially
}

# Gradually shift traffic
# 90% blue, 10% green → 50/50 → 10% blue, 90% green → 100% green

# Terminate old environment (blue)
```

### Canary Deployment

```hcl
resource "aws_lb_listener_rule" "canary" {
  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.canary.arn
    weight           = 10  # 10% to canary
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.stable.arn
    weight           = 90  # 90% to stable
  }
}
```

## 📚 Further Reading

- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)
- [GCP Architecture Framework](https://cloud.google.com/architecture/framework)
- [Azure Architecture Center](https://docs.microsoft.com/azure/architecture/)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

---

[← Back to README](README.md)
