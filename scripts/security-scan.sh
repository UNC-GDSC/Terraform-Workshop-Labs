#!/bin/bash
set -e

echo "🔒 Running security scans..."

# Check if tfsec is installed
if ! command -v tfsec &> /dev/null; then
    echo "⚠️  tfsec not found. Install with: brew install tfsec (or see https://github.com/aquasecurity/tfsec)"
    echo "Skipping tfsec scan..."
else
    echo "Running tfsec..."
    tfsec . --soft-fail || true
fi

# Check if checkov is installed
if ! command -v checkov &> /dev/null; then
    echo "⚠️  checkov not found. Install with: pip install checkov"
    echo "Skipping checkov scan..."
else
    echo "Running checkov..."
    checkov -d . --quiet --compact --soft-fail || true
fi

echo ""
echo "✅ Security scan complete!"
echo "Review any findings above and address high/critical issues."
