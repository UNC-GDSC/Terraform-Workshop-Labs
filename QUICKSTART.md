# Quick Start Guide

Get up and running with Terraform Workshop Labs in minutes!

## ⚡ 5-Minute Setup

### Step 1: Install Prerequisites

**macOS**
```bash
# Install Homebrew if needed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install Terraform
brew tap hashicorp/tap
brew install hashicorp/tap/terraform

# Install cloud CLIs
brew install awscli
brew install --cask google-cloud-sdk
brew install azure-cli
```

**Linux**
```bash
# Install Terraform
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform

# Install AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

# Install gcloud CLI
curl https://sdk.cloud.google.com | bash
exec -l $SHELL

# Install Azure CLI
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
```

**Windows**
```powershell
# Install using Chocolatey
choco install terraform
choco install awscli
choco install gcloudsdk
choco install azure-cli
```

### Step 2: Configure Cloud Credentials

**AWS**
```bash
aws configure
# Enter your Access Key ID, Secret Access Key, and region
```

**GCP**
```bash
gcloud init
gcloud auth application-default login
```

**Azure**
```bash
az login
az account set --subscription "YOUR_SUBSCRIPTION_ID"
```

### Step 3: Run Your First Lab

```bash
# Clone the repository
git clone https://github.com/UNC-GDSC/Terraform-Workshop-Labs.git
cd Terraform-Workshop-Labs

# Choose your first lab (AWS example)
cd aws/labs/01-beginner/lab1-first-ec2

# Create your variables file
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars  # Edit with your values

# Generate SSH key
ssh-keygen -t rsa -b 4096 -f ~/.ssh/terraform-lab-key -N ""

# Get your public IP
curl https://ifconfig.me

# Update terraform.tfvars with:
# - your SSH public key (cat ~/.ssh/terraform-lab-key.pub)
# - your IP address (from curl above)

# Run Terraform!
terraform init
terraform plan
terraform apply

# Access your instance
ssh -i ~/.ssh/terraform-lab-key ec2-user@$(terraform output -raw instance_public_ip)

# When done, clean up
terraform destroy
```

## 🎯 Recommended Learning Path

### Week 1: Basics
1. **Day 1-2**: AWS Lab 1 (EC2) - Learn Terraform basics
2. **Day 3**: AWS Lab 2 (S3) - Understand resource dependencies
3. **Day 4**: AWS Lab 3 (VPC) - Master networking basics
4. **Day 5**: GCP Lab 1 (Compute) - Compare with AWS
5. **Day 6-7**: Azure Lab 1 (VM) - Multi-cloud exposure

### Week 2: Intermediate
1. **Day 8-10**: AWS Multi-Tier App - Real-world architecture
2. **Day 11-12**: GCP Load Balanced App - Learn load balancing
3. **Day 13-14**: Azure App Service - PaaS concepts

### Week 3: Advanced
1. **Day 15-17**: AWS EKS Cluster - Kubernetes on cloud
2. **Day 18-19**: GCP Multi-Region - High availability
3. **Day 20-21**: Azure Hub-Spoke - Enterprise networking

## 🚀 Power User Setup

For frequent users, install all tools:

```bash
# Run our setup script
make install-tools

# Install pre-commit hooks
pre-commit install

# Verify everything
terraform --version
aws --version
gcloud version
az version
```

## 💡 Pro Tips

### Use Makefile Commands

```bash
# Validate all labs
make validate

# Check formatting
make format-check

# Run security scan
make security

# Quick validation of specific lab
make validate-lab CLOUD_PROVIDER=aws LAB_NAME=lab1-first-ec2
```

### Set Up Aliases

Add to your `.bashrc` or `.zshrc`:

```bash
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'
alias tfo='terraform output'

# Lab navigation
alias tfaws='cd ~/Terraform-Workshop-Labs/aws/labs'
alias tfgcp='cd ~/Terraform-Workshop-Labs/gcp/labs'
alias tfazure='cd ~/Terraform-Workshop-Labs/azure/labs'
```

### Use Auto-Complete

```bash
# Terraform auto-complete
terraform -install-autocomplete

# AWS auto-complete
complete -C '/usr/local/bin/aws_completer' aws

# gcloud auto-complete
source $(brew --prefix)/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.bash.inc
```

## 🛡️ Cost Saving Tips

1. **Use Free Tier Resources**
   - AWS: t2.micro instances
   - GCP: e2-micro instances
   - Azure: B1s instances

2. **Destroy Immediately**
   ```bash
   terraform destroy -auto-approve
   ```

3. **Set Billing Alerts**
   ```bash
   # AWS
   aws cloudwatch put-metric-alarm --alarm-name lab-budget ...

   # GCP
   gcloud alpha billing budgets create ...

   # Azure
   az consumption budget create ...
   ```

4. **Check Resource Status**
   ```bash
   # AWS
   aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId,State.Name]'

   # GCP
   gcloud compute instances list

   # Azure
   az vm list --output table
   ```

## 📚 Next Steps

1. ✅ Complete beginner labs for one cloud provider
2. ✅ Try the same lab on other providers to compare
3. ✅ Move to intermediate labs
4. ✅ Build your own project using learned patterns
5. ✅ Contribute back to this repository!

## 🆘 Troubleshooting

**Terraform command not found**
```bash
# Verify installation
which terraform
terraform --version

# Reinstall if needed
make install-tools
```

**Cloud authentication errors**
```bash
# AWS
aws sts get-caller-identity

# GCP
gcloud auth list

# Azure
az account show
```

**State lock errors**
```bash
# If using local state
rm -rf .terraform
terraform init
```

## 🎓 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [GCP Documentation](https://cloud.google.com/docs)
- [Azure Documentation](https://docs.microsoft.com/azure/)

---

**Ready to start? Pick a lab and dive in!** 🚀

[← Back to README](README.md)
