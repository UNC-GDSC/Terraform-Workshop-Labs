# Terraform & Cloud Commands Cheat Sheet

## 🔧 Terraform Commands

### Essential Workflow
```bash
terraform init              # Initialize working directory
terraform plan              # Preview changes
terraform apply             # Apply changes
terraform destroy           # Destroy resources
terraform output            # Show outputs
terraform show              # Show current state
```

### State Management
```bash
terraform state list                    # List resources in state
terraform state show <resource>         # Show specific resource
terraform state rm <resource>           # Remove resource from state
terraform state mv <source> <dest>      # Move resource in state
terraform import <resource> <id>        # Import existing resource
terraform refresh                       # Update state with real infrastructure
```

### Workspace Management
```bash
terraform workspace list                # List workspaces
terraform workspace new <name>          # Create workspace
terraform workspace select <name>       # Switch workspace
terraform workspace delete <name>       # Delete workspace
```

### Formatting & Validation
```bash
terraform fmt                  # Format code
terraform fmt -check           # Check formatting
terraform fmt -recursive       # Format all subdirectories
terraform validate             # Validate configuration
terraform validate -json       # JSON output
```

### Advanced Operations
```bash
terraform plan -out=plan.tfplan         # Save plan to file
terraform apply plan.tfplan              # Apply saved plan
terraform apply -auto-approve            # Skip confirmation
terraform destroy -auto-approve          # Skip confirmation
terraform plan -target=<resource>        # Plan specific resource
terraform apply -target=<resource>       # Apply specific resource
terraform taint <resource>               # Mark resource for recreation
terraform untaint <resource>             # Remove taint
terraform graph                          # Generate dependency graph
terraform graph | dot -Tsvg > graph.svg  # Visualize graph
```

### Variables
```bash
terraform apply -var="key=value"                    # Single variable
terraform apply -var-file="prod.tfvars"             # Variable file
terraform apply -var-file="secrets.tfvars"          # Multiple files
TF_VAR_name=value terraform apply                   # Environment variable
```

### Debugging
```bash
TF_LOG=DEBUG terraform apply            # Enable debug logging
TF_LOG=TRACE terraform apply            # Verbose logging
TF_LOG_PATH=terraform.log terraform apply  # Log to file
terraform console                       # Interactive console
terraform providers                     # Show providers
terraform version                       # Show version
```

## ☁️ AWS CLI Commands

### EC2
```bash
# List instances
aws ec2 describe-instances

# List running instances
aws ec2 describe-instances --filters "Name=instance-state-name,Values=running"

# Stop instance
aws ec2 stop-instances --instance-ids i-1234567890abcdef0

# Terminate instance
aws ec2 terminate-instances --instance-ids i-1234567890abcdef0

# Get instance metadata
aws ec2 describe-instances --instance-ids i-1234567890abcdef0
```

### S3
```bash
# List buckets
aws s3 ls

# List bucket contents
aws s3 ls s3://bucket-name

# Upload file
aws s3 cp file.txt s3://bucket-name/

# Download file
aws s3 cp s3://bucket-name/file.txt ./

# Sync directory
aws s3 sync ./local-dir s3://bucket-name/

# Delete bucket (must be empty)
aws s3 rb s3://bucket-name
```

### VPC
```bash
# List VPCs
aws ec2 describe-vpcs

# List subnets
aws ec2 describe-subnets

# List security groups
aws ec2 describe-security-groups
```

### IAM
```bash
# Get current user
aws sts get-caller-identity

# List users
aws iam list-users

# Create user
aws iam create-user --user-name terraform-user
```

### Cost & Billing
```bash
# Get cost and usage
aws ce get-cost-and-usage --time-period Start=2024-01-01,End=2024-01-31 --granularity MONTHLY --metrics BlendedCost
```

## ☁️ GCP gcloud Commands

### Compute Engine
```bash
# List instances
gcloud compute instances list

# Create instance
gcloud compute instances create instance-name --machine-type=e2-micro

# Delete instance
gcloud compute instances delete instance-name

# SSH into instance
gcloud compute ssh instance-name

# List zones
gcloud compute zones list
```

### Storage
```bash
# List buckets
gcloud storage buckets list

# Create bucket
gcloud storage buckets create gs://bucket-name

# Upload file
gcloud storage cp file.txt gs://bucket-name/

# Download file
gcloud storage cp gs://bucket-name/file.txt ./
```

### Projects
```bash
# List projects
gcloud projects list

# Set project
gcloud config set project PROJECT_ID

# Get current project
gcloud config get-value project
```

### Authentication
```bash
# Login
gcloud auth login

# Application default login (for Terraform)
gcloud auth application-default login

# List accounts
gcloud auth list

# Service account login
gcloud auth activate-service-account --key-file=key.json
```

### Services
```bash
# Enable API
gcloud services enable compute.googleapis.com

# List enabled services
gcloud services list --enabled
```

## ☁️ Azure CLI Commands

### Virtual Machines
```bash
# List VMs
az vm list --output table

# Create VM
az vm create --resource-group myRG --name myVM --image Ubuntu2204

# Delete VM
az vm delete --resource-group myRG --name myVM

# Start VM
az vm start --resource-group myRG --name myVM

# Stop VM
az vm stop --resource-group myRG --name myVM
```

### Resource Groups
```bash
# List resource groups
az group list --output table

# Create resource group
az group create --name myRG --location eastus

# Delete resource group (and all resources)
az group delete --name myRG
```

### Storage
```bash
# List storage accounts
az storage account list --output table

# Create storage account
az storage account create --name mystorageaccount --resource-group myRG

# List blobs
az storage blob list --account-name mystorageaccount --container-name mycontainer
```

### Authentication
```bash
# Login
az login

# List accounts
az account list --output table

# Set subscription
az account set --subscription "subscription-id"

# Show current subscription
az account show
```

### AKS (Kubernetes)
```bash
# List clusters
az aks list --output table

# Get credentials
az aks get-credentials --resource-group myRG --name myAKSCluster

# Browse dashboard
az aks browse --resource-group myRG --name myAKSCluster
```

## 📊 Useful One-Liners

### Clean Up All Terraform Files
```bash
find . -type d -name ".terraform" -exec rm -rf {} + 2>/dev/null || true
find . -type f -name "terraform.tfstate*" -exec rm -f {} +
find . -type f -name ".terraform.lock.hcl" -exec rm -f {} +
```

### Validate All Labs
```bash
for dir in $(find . -name "main.tf" -type f | xargs dirname); do
  echo "Validating $dir"
  (cd "$dir" && terraform init -backend=false && terraform validate)
done
```

### Format All Terraform Files
```bash
terraform fmt -recursive .
```

### Count Resources by Type
```bash
terraform state list | cut -d. -f1 | sort | uniq -c
```

### Get All Outputs as JSON
```bash
terraform output -json | jq
```

### Show Plan in Color
```bash
terraform plan -no-color | grep -E '(^.*[#~+-] .*|^[[:alpha:]])'
```

## 🔐 Security Best Practices

```bash
# Scan with tfsec
tfsec .

# Scan with checkov
checkov -d .

# Check for secrets
git secrets --scan

# Validate IAM policies
aws iam simulate-principal-policy --policy-source-arn arn:aws:iam::ACCOUNT:user/USERNAME --action-names s3:GetObject
```

## 💰 Cost Estimation

```bash
# Using Infracost
infracost breakdown --path .

# AWS Cost Explorer
aws ce get-cost-and-usage --time-period Start=2024-01-01,End=2024-01-31 --granularity MONTHLY --metrics BlendedCost --group-by Type=SERVICE

# GCP Cost
gcloud billing accounts list

# Azure Cost
az consumption usage list
```

## 🎯 Pro Tips

```bash
# Use watch for real-time updates
watch -n 5 'aws ec2 describe-instances --query "Reservations[].Instances[].[InstanceId,State.Name]"'

# JSON output with jq
aws ec2 describe-instances | jq '.Reservations[].Instances[] | {id: .InstanceId, state: .State.Name}'

# Table output
gcloud compute instances list --format="table(name,zone,machineType,status)"

# Quick SSH without remembering IP
ssh -i ~/.ssh/terraform-lab-key ec2-user@$(terraform output -raw instance_public_ip)

# Auto-approve with confirmation bypass
yes yes | terraform destroy

# Parallel terraform operations (careful!)
ls -d */ | xargs -P 4 -I {} sh -c 'cd {} && terraform init && terraform validate'
```

---

**Pro Tip:** Bookmark this page for quick reference! 🔖

[← Back to README](README.md)
