#!/bin/bash
set -e

echo "🔧 Installing required tools..."

# Detect OS
OS="$(uname -s)"

# Install Terraform
if ! command -v terraform &> /dev/null; then
    echo "Installing Terraform..."
    if [ "$OS" = "Darwin" ]; then
        brew tap hashicorp/tap
        brew install hashicorp/tap/terraform
    elif [ "$OS" = "Linux" ]; then
        wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
        echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
        sudo apt update && sudo apt install terraform
    fi
else
    echo "✅ Terraform already installed"
fi

# Install tflint
if ! command -v tflint &> /dev/null; then
    echo "Installing tflint..."
    if [ "$OS" = "Darwin" ]; then
        brew install tflint
    elif [ "$OS" = "Linux" ]; then
        curl -s https://raw.githubusercontent.com/terraform-linters/tflint/master/install_linux.sh | bash
    fi
else
    echo "✅ tflint already installed"
fi

# Install tfsec
if ! command -v tfsec &> /dev/null; then
    echo "Installing tfsec..."
    if [ "$OS" = "Darwin" ]; then
        brew install tfsec
    elif [ "$OS" = "Linux" ]; then
        curl -s https://raw.githubusercontent.com/aquasecurity/tfsec/master/scripts/install_linux.sh | bash
    fi
else
    echo "✅ tfsec already installed"
fi

# Install terraform-docs
if ! command -v terraform-docs &> /dev/null; then
    echo "Installing terraform-docs..."
    if [ "$OS" = "Darwin" ]; then
        brew install terraform-docs
    elif [ "$OS" = "Linux" ]; then
        curl -Lo ./terraform-docs.tar.gz https://github.com/terraform-docs/terraform-docs/releases/download/v0.17.0/terraform-docs-v0.17.0-linux-amd64.tar.gz
        tar -xzf terraform-docs.tar.gz
        chmod +x terraform-docs
        sudo mv terraform-docs /usr/local/bin/
        rm terraform-docs.tar.gz
    fi
else
    echo "✅ terraform-docs already installed"
fi

# Install pre-commit
if ! command -v pre-commit &> /dev/null; then
    echo "Installing pre-commit..."
    pip3 install pre-commit
else
    echo "✅ pre-commit already installed"
fi

# Install checkov
if ! command -v checkov &> /dev/null; then
    echo "Installing checkov..."
    pip3 install checkov
else
    echo "✅ checkov already installed"
fi

echo ""
echo "✅ All tools installed successfully!"
echo ""
echo "Installed versions:"
terraform version | head -1
tflint --version
tfsec --version
terraform-docs --version
pre-commit --version
checkov --version
