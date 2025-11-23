# AWS Infrastructure Labs

Comprehensive hands-on labs for learning Infrastructure as Code on Amazon Web Services using Terraform.

## 🎯 Overview

These labs progressively build your AWS infrastructure skills from deploying a single EC2 instance to complex multi-region architectures. Each lab includes real-world scenarios and AWS best practices.

## 📋 Prerequisites

### Required
- AWS Account ([Create Free Tier Account](https://aws.amazon.com/free/))
- AWS CLI installed and configured
- Terraform >= 1.0

### Setup AWS Credentials

```bash
# Configure AWS CLI
aws configure

# Or set environment variables
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

### Verify Setup
```bash
aws sts get-caller-identity
terraform --version
```

## 🚀 Lab Paths

### 🌱 Beginner Labs (1-2 hours each)

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [First EC2 Instance](./labs/01-beginner/lab1-first-ec2) | EC2, Security Groups, SSH |
| **Lab 2** | [S3 Static Website](./labs/01-beginner/lab2-s3-website) | S3, Bucket Policies, Static Hosting |
| **Lab 3** | [VPC Basics](./labs/01-beginner/lab3-vpc-basics) | VPC, Subnets, Internet Gateway |
| **Lab 4** | [RDS Database](./labs/01-beginner/lab4-rds-database) | RDS, Database Security, Backups |
| **Lab 5** | [IAM Users & Policies](./labs/01-beginner/lab5-iam-basics) | IAM, Policies, Roles |

### 🔧 Intermediate Labs (2-4 hours each)

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [Multi-Tier Web App](./labs/02-intermediate/lab1-multi-tier-app) | ALB, Target Groups, Multi-AZ |
| **Lab 2** | [Auto Scaling](./labs/02-intermediate/lab2-auto-scaling) | ASG, Launch Templates, CloudWatch |
| **Lab 3** | [Serverless API](./labs/02-intermediate/lab3-lambda-api) | Lambda, API Gateway, DynamoDB |
| **Lab 4** | [ECS Fargate](./labs/02-intermediate/lab4-ecs-fargate) | ECS, Fargate, Container Registry |
| **Lab 5** | [CloudFront CDN](./labs/02-intermediate/lab5-cloudfront-cdn) | CloudFront, S3 Origin, SSL/TLS |

### 🏗️ Advanced Labs (4-8 hours each)

| Lab | Topic | Key Concepts |
|-----|-------|--------------|
| **Lab 1** | [Multi-Region Architecture](./labs/03-advanced/lab1-multi-region) | Route53, Cross-Region Replication |
| **Lab 2** | [EKS Cluster](./labs/03-advanced/lab2-eks-cluster) | EKS, Kubernetes, IRSA |
| **Lab 3** | [CI/CD Pipeline](./labs/03-advanced/lab3-cicd-pipeline) | CodePipeline, CodeBuild, CodeDeploy |
| **Lab 4** | [Enterprise VPC](./labs/03-advanced/lab4-enterprise-vpc) | Transit Gateway, VPN, PrivateLink |
| **Lab 5** | [Disaster Recovery](./labs/03-advanced/lab5-disaster-recovery) | Backup, Snapshots, Failover |

## 💡 Best Practices

These labs follow AWS Well-Architected Framework:

- **Security**: Encryption at rest/transit, least privilege IAM
- **Reliability**: Multi-AZ deployments, automated backups
- **Performance**: Right-sized resources, caching strategies
- **Cost Optimization**: Resource tagging, auto-scaling
- **Operational Excellence**: Infrastructure as code, monitoring

## 📊 Cost Management

### Cost Estimates
- **Beginner Labs**: $0.10 - $0.50/hour
- **Intermediate Labs**: $0.50 - $2.00/hour
- **Advanced Labs**: $2.00 - $5.00/hour

### Cost Saving Tips
1. Use `t2.micro` or `t3.micro` (free tier eligible)
2. Destroy resources immediately after labs
3. Use AWS Free Tier when available
4. Set up billing alerts
5. Enable cost allocation tags

### Set Up Billing Alert
```bash
aws cloudwatch put-metric-alarm \
  --alarm-name lab-cost-alert \
  --alarm-description "Alert when costs exceed $10" \
  --metric-name EstimatedCharges \
  --namespace AWS/Billing \
  --statistic Maximum \
  --period 21600 \
  --threshold 10 \
  --comparison-operator GreaterThanThreshold
```

## 🔒 Security Considerations

1. **Never Commit Credentials**
   - Use AWS credentials file or environment variables
   - Add `*.tfvars` to `.gitignore`

2. **Use IAM Roles**
   - Prefer IAM roles over access keys
   - Follow least privilege principle

3. **Enable Encryption**
   - Use encrypted S3 buckets
   - Enable RDS encryption
   - Use SSL/TLS for data in transit

4. **Network Security**
   - Restrict security group rules
   - Use private subnets for databases
   - Enable VPC Flow Logs

## 🧹 Cleanup

Always destroy resources after completing labs:

```bash
terraform destroy -auto-approve
```

Verify in AWS Console:
- EC2 Instances terminated
- Load Balancers deleted
- RDS instances removed
- S3 buckets emptied (if needed)

## 🆘 Troubleshooting

### Common Issues

**Issue: terraform init fails**
```bash
# Clear cache and retry
rm -rf .terraform
terraform init
```

**Issue: Insufficient permissions**
```bash
# Check your IAM permissions
aws iam get-user
aws iam list-attached-user-policies --user-name YOUR_USERNAME
```

**Issue: Resource already exists**
```bash
# Import existing resource or use different name
terraform import aws_instance.example i-1234567890abcdef0
```

**Issue: State lock**
```bash
# If using remote state with locking
terraform force-unlock LOCK_ID
```

## 📚 Additional Resources

- [AWS Terraform Provider Docs](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)
- [AWS Free Tier](https://aws.amazon.com/free/)
- [Terraform AWS Modules](https://github.com/terraform-aws-modules)

## 🎓 Learning Path

1. Start with **Beginner Labs 1-3** to understand core concepts
2. Complete remaining beginner labs for breadth
3. Move to **Intermediate Labs** for real-world scenarios
4. Tackle **Advanced Labs** for production patterns

Happy Learning! 🚀
