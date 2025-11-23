# Lab 1: Deploy Your First EC2 Instance

## 🎯 Objectives

By the end of this lab, you will:
- Understand basic Terraform syntax and workflow
- Deploy an EC2 instance on AWS
- Configure security groups for SSH access
- Connect to your instance via SSH
- Clean up resources using Terraform

## ⏱️ Estimated Time
30-45 minutes

## 💰 Cost Estimate
~$0.01/hour (t2.micro is free tier eligible)

## 📋 Prerequisites

- AWS account with appropriate permissions
- AWS CLI configured with credentials
- Terraform installed (>= 1.0)
- SSH client installed

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│           AWS Region                │
│  ┌──────────────────────────────┐  │
│  │   Default VPC                 │  │
│  │  ┌────────────────────────┐  │  │
│  │  │  EC2 Instance          │  │  │
│  │  │  - t2.micro            │  │  │
│  │  │  - Amazon Linux 2023   │  │  │
│  │  │  - Public IP           │  │  │
│  │  └────────────────────────┘  │  │
│  │            ↑                  │  │
│  │  ┌────────────────────────┐  │  │
│  │  │  Security Group        │  │  │
│  │  │  - SSH (port 22)       │  │  │
│  │  └────────────────────────┘  │  │
│  └──────────────────────────────┘  │
└─────────────────────────────────────┘
         ↑
    SSH Access (Your IP)
```

## 📝 Instructions

### Step 1: Review the Terraform Configuration

Examine the provided files:
- `main.tf` - Main infrastructure configuration
- `variables.tf` - Input variables
- `outputs.tf` - Output values
- `terraform.tfvars.example` - Example variable values

### Step 2: Create Your Variables File

```bash
# Copy the example file
cp terraform.tfvars.example terraform.tfvars

# Edit with your values
nano terraform.tfvars
```

Update these values:
- `aws_region` - Your preferred AWS region
- `allowed_ssh_cidr` - Your public IP (find at https://ifconfig.me)

### Step 3: Generate SSH Key Pair (if needed)

```bash
# Generate new SSH key pair
ssh-keygen -t rsa -b 4096 -f ~/.ssh/terraform-lab-key -N ""

# The public key will be used in terraform.tfvars
cat ~/.ssh/terraform-lab-key.pub
```

### Step 4: Initialize Terraform

```bash
terraform init
```

This downloads the AWS provider and sets up the working directory.

### Step 5: Review the Execution Plan

```bash
terraform plan
```

Review what Terraform will create:
- 1 EC2 instance
- 1 Security group
- 1 Key pair

### Step 6: Apply the Configuration

```bash
terraform apply
```

Type `yes` when prompted. Terraform will:
1. Create the security group
2. Register your SSH key
3. Launch the EC2 instance

### Step 7: Connect to Your Instance

```bash
# Get the public IP from Terraform output
terraform output instance_public_ip

# SSH into your instance
ssh -i ~/.ssh/terraform-lab-key ec2-user@$(terraform output -raw instance_public_ip)

# Once connected, try some commands:
whoami
uname -a
curl http://169.254.169.254/latest/meta-data/instance-type
exit
```

### Step 8: Explore Terraform State

```bash
# View the state
terraform show

# List resources in state
terraform state list

# View specific resource
terraform state show aws_instance.web
```

### Step 9: Make a Change

Try modifying the instance:

```bash
# Edit terraform.tfvars and change instance_type to "t3.micro"
nano terraform.tfvars

# Preview the change
terraform plan

# Apply the change
terraform apply
```

Note: This will cause instance replacement (downtime).

### Step 10: Clean Up

```bash
# Destroy all resources
terraform destroy

# Verify in AWS Console that instance is terminated
```

## ✅ Validation

Verify your deployment:

1. **Instance Running**
   ```bash
   aws ec2 describe-instances \
     --filters "Name=tag:Name,Values=terraform-lab-instance" \
     --query "Reservations[].Instances[?State.Name=='running'].InstanceId"
   ```

2. **SSH Access**
   ```bash
   ssh -i ~/.ssh/terraform-lab-key ec2-user@$(terraform output -raw instance_public_ip) echo "Success!"
   ```

3. **Terraform Outputs**
   ```bash
   terraform output
   ```

## 🎓 Key Concepts Learned

### Terraform Workflow
1. **Write** - Define infrastructure as code
2. **Init** - Initialize working directory
3. **Plan** - Preview changes
4. **Apply** - Create/update resources
5. **Destroy** - Remove resources

### AWS Resources
- **EC2 Instance** - Virtual machine in the cloud
- **Security Group** - Virtual firewall rules
- **Key Pair** - SSH authentication

### Terraform Syntax
```hcl
resource "aws_instance" "web" {
  # resource_type, local_name
  ami           = data.aws_ami.amazon_linux.id  # Arguments
  instance_type = var.instance_type
}
```

## 🔍 Explore Further

### Experiment 1: Add Tags
Add more tags to your instance:
```hcl
tags = {
  Name        = "terraform-lab-instance"
  Environment = "learning"
  Project     = "terraform-workshop"
  Owner       = "your-name"
}
```

### Experiment 2: User Data
Add a startup script:
```hcl
user_data = <<-EOF
  #!/bin/bash
  yum update -y
  yum install -y httpd
  systemctl start httpd
  systemctl enable httpd
  echo "<h1>Hello from Terraform!</h1>" > /var/www/html/index.html
EOF
```

Then add port 80 to the security group and visit the public IP in your browser.

### Experiment 3: Multiple Instances
Use `count` to create multiple instances:
```hcl
resource "aws_instance" "web" {
  count         = 3
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  # ... other settings
}
```

## 🐛 Troubleshooting

### Issue: SSH Connection Refused

**Cause**: Security group not allowing your IP or instance not ready

**Solution**:
```bash
# Verify security group rule
terraform state show aws_security_group.allow_ssh

# Wait for instance to fully initialize
aws ec2 describe-instance-status --instance-ids $(terraform output -raw instance_id)

# Verify your current public IP hasn't changed
curl https://ifconfig.me
```

### Issue: Permission Denied (publickey)

**Cause**: Using wrong SSH key or key not loaded

**Solution**:
```bash
# Verify key file
ls -la ~/.ssh/terraform-lab-key

# Check permissions (should be 600)
chmod 600 ~/.ssh/terraform-lab-key

# Explicitly specify key
ssh -i ~/.ssh/terraform-lab-key ec2-user@<public-ip>
```

### Issue: Error Creating Instance - Insufficient Capacity

**Cause**: AWS doesn't have capacity for instance type in that AZ

**Solution**:
```bash
# Try different region or wait
# Or specify different availability zone in terraform.tfvars
```

## 📚 Additional Resources

- [AWS EC2 User Guide](https://docs.aws.amazon.com/ec2/)
- [Terraform AWS Provider - EC2](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance)
- [Amazon Linux 2023 User Guide](https://docs.aws.amazon.com/linux/al2023/)

## ⏭️ Next Steps

Continue to [Lab 2: S3 Static Website](../lab2-s3-website/README.md) to learn about object storage and static website hosting.

---

**Congratulations! 🎉** You've deployed your first infrastructure as code!
