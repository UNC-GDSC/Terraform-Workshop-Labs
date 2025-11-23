# Lab 3: VPC Basics - Custom Network Infrastructure

## 🎯 Objectives

By the end of this lab, you will:
- Create a custom VPC from scratch
- Configure public and private subnets
- Set up an Internet Gateway
- Configure route tables
- Understand CIDR blocks and IP addressing
- Deploy instances in different subnets

## ⏱️ Estimated Time
45-60 minutes

## 💰 Cost Estimate
~$0.02/hour (minimal cost for VPC resources)

## 📋 Prerequisites

- AWS account
- Terraform installed
- Completion of Lab 1 recommended

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────┐
│  VPC (10.0.0.0/16)                                  │
│                                                      │
│  ┌──────────────────────┐  ┌───────────────────┐   │
│  │ Public Subnet        │  │ Private Subnet    │   │
│  │ 10.0.1.0/24          │  │ 10.0.2.0/24       │   │
│  │                      │  │                   │   │
│  │ ┌────────────────┐  │  │ ┌───────────────┐ │   │
│  │ │ Web Server     │  │  │ │ Database      │ │   │
│  │ │ (Public IP)    │  │  │ │ (Private IP)  │ │   │
│  │ └────────────────┘  │  │ └───────────────┘ │   │
│  └──────────────────────┘  └───────────────────┘   │
│           │                         │               │
│    ┌──────────────┐                 │               │
│    │ Internet GW  │                 │               │
│    └──────────────┘                 │               │
│           │                         │               │
└───────────┼─────────────────────────┼───────────────┘
            │                         │
         Internet              No direct
                             Internet access
```

## 📝 Instructions

### Step 1: Understand VPC Components

A VPC consists of:
- **CIDR Block**: IP address range for your VPC
- **Subnets**: Subdivisions of your VPC
- **Internet Gateway**: Allows internet access
- **Route Tables**: Define traffic routing rules
- **Security Groups**: Virtual firewalls

### Step 2: Configure Variables

```bash
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars
```

### Step 3: Deploy the VPC

```bash
terraform init
terraform plan
terraform apply
```

### Step 4: Explore the VPC

```bash
# Get VPC ID
terraform output vpc_id

# List subnets
aws ec2 describe-subnets --filters "Name=vpc-id,Values=$(terraform output -raw vpc_id)"

# View route tables
aws ec2 describe-route-tables --filters "Name=vpc-id,Values=$(terraform output -raw vpc_id)"
```

### Step 5: Understand CIDR Blocks

```bash
# VPC CIDR: 10.0.0.0/16 provides 65,536 IP addresses
# Public Subnet: 10.0.1.0/24 provides 256 IP addresses
# Private Subnet: 10.0.2.0/24 provides 256 IP addresses
```

### Step 6: Verify Internet Connectivity

The public subnet has a route to the Internet Gateway:
```bash
aws ec2 describe-route-tables \
  --filters "Name=association.subnet-id,Values=$(terraform output -raw public_subnet_id)" \
  --query 'RouteTables[].Routes'
```

### Step 7: Test with EC2 Instance (Optional)

Deploy a test instance in the public subnet to verify connectivity.

### Step 8: Clean Up

```bash
terraform destroy
```

## ✅ Validation

1. **VPC Created**
   ```bash
   aws ec2 describe-vpcs --vpc-ids $(terraform output -raw vpc_id)
   ```

2. **Subnets Exist**
   ```bash
   terraform output public_subnet_id
   terraform output private_subnet_id
   ```

3. **Internet Gateway Attached**
   ```bash
   aws ec2 describe-internet-gateways \
     --filters "Name=attachment.vpc-id,Values=$(terraform output -raw vpc_id)"
   ```

## 🎓 Key Concepts Learned

### CIDR Notation
- `/16` = 65,536 IPs (256 * 256)
- `/24` = 256 IPs
- `/32` = 1 IP (single host)

### Public vs Private Subnets
- **Public**: Has route to Internet Gateway (0.0.0.0/0 → IGW)
- **Private**: No direct internet route

### Route Tables
- Control traffic flow within VPC
- Each subnet associated with one route table
- Default route allows intra-VPC communication

## 🔍 Explore Further

### Experiment 1: Add More Subnets

Create additional subnets in different AZs:
```hcl
resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.3.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
}
```

### Experiment 2: NAT Gateway

Add NAT Gateway for private subnet internet access:
```hcl
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public.id
}
```

### Experiment 3: VPC Flow Logs

Enable traffic logging:
```hcl
resource "aws_flow_log" "main" {
  vpc_id          = aws_vpc.main.id
  traffic_type    = "ALL"
  iam_role_arn    = aws_iam_role.flow_log.arn
  log_destination = aws_cloudwatch_log_group.flow_log.arn
}
```

## 🐛 Troubleshooting

### Issue: Subnet CIDR Conflicts

**Solution**: Ensure subnet CIDRs don't overlap and are within VPC CIDR

### Issue: Can't Delete VPC

**Solution**: Delete dependencies first (instances, load balancers, etc.)

## 📚 Additional Resources

- [VPC User Guide](https://docs.aws.amazon.com/vpc/latest/userguide/)
- [CIDR Calculator](https://www.subnet-calculator.com/cidr.php)
- [Terraform AWS VPC Module](https://registry.terraform.io/modules/terraform-aws-modules/vpc/aws)

## ⏭️ Next Steps

Continue to [Lab 4: RDS Database](../lab4-rds-database/README.md) to deploy a managed database in your VPC.

---

**Excellent work! 🎉** You've created your own network infrastructure!
