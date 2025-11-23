#!/bin/bash
set -e

echo "🔍 Validating all Terraform configurations..."

failed=0
total=0

# Find all directories containing main.tf
for dir in $(find . -name "main.tf" -type f | xargs dirname | sort -u); do
    total=$((total + 1))
    echo ""
    echo "📁 Validating: $dir"

    cd "$dir"

    # Format check
    if ! terraform fmt -check > /dev/null 2>&1; then
        echo "❌ Format check failed in $dir"
        failed=$((failed + 1))
        cd - > /dev/null
        continue
    fi

    # Init
    if ! terraform init -backend=false > /dev/null 2>&1; then
        echo "❌ Init failed in $dir"
        failed=$((failed + 1))
        cd - > /dev/null
        continue
    fi

    # Validate
    if ! terraform validate > /dev/null 2>&1; then
        echo "❌ Validation failed in $dir"
        failed=$((failed + 1))
        cd - > /dev/null
        continue
    fi

    echo "✅ Validation passed in $dir"
    cd - > /dev/null
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📊 Validation Summary"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Total labs: $total"
echo "Passed: $((total - failed))"
echo "Failed: $failed"
echo ""

if [ $failed -eq 0 ]; then
    echo "🎉 All validations passed!"
    exit 0
else
    echo "❌ Some validations failed"
    exit 1
fi
