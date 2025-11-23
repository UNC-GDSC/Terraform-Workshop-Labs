# Security Policy

## Reporting Security Vulnerabilities

If you discover a security vulnerability in this project, please report it by emailing the maintainers. Do not create a public GitHub issue.

## Security Best Practices for Labs

### General Guidelines

1. **Never Commit Credentials**
   - All `*.tfvars` files are gitignored
   - Use environment variables or credential files
   - Never hardcode API keys, passwords, or secrets

2. **Use Least Privilege**
   - Create IAM users/roles with minimal permissions
   - Review and restrict security group rules
   - Use principle of least privilege for all resources

3. **Enable Encryption**
   - Enable encryption at rest for all storage
   - Use TLS/SSL for data in transit
   - Enable server-side encryption for S3, RDS, etc.

4. **Resource Isolation**
   - Use separate accounts/projects for production
   - Implement network segmentation
   - Use private subnets for sensitive resources

5. **Clean Up Resources**
   - Always run `terraform destroy` after labs
   - Check cloud console to verify deletion
   - Set up billing alerts to prevent unexpected charges

### AWS Security

```hcl
# Enable encryption for S3
resource "aws_s3_bucket_server_side_encryption_configuration" "example" {
  bucket = aws_s3_bucket.example.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Require IMDSv2 for EC2
metadata_options {
  http_endpoint               = "enabled"
  http_tokens                 = "required"
  http_put_response_hop_limit = 1
}
```

### GCP Security

```hcl
# Enable shielded VM
shielded_instance_config {
  enable_secure_boot          = true
  enable_vtpm                 = true
  enable_integrity_monitoring = true
}

# Use service accounts, not user credentials
resource "google_service_account" "sa" {
  account_id   = "terraform-sa"
  display_name = "Terraform Service Account"
}
```

### Azure Security

```hcl
# Enable disk encryption
os_disk {
  caching              = "ReadWrite"
  storage_account_type = "Premium_LRS"
  disk_encryption_set_id = azurerm_disk_encryption_set.example.id
}

# Use managed identities
identity {
  type = "SystemAssigned"
}
```

## Security Scanning

All code is scanned with:
- **tfsec** - Terraform security scanner
- **checkov** - Infrastructure as Code scanner
- **GitHub Dependabot** - Dependency scanning

Run security scans locally:
```bash
make security
```

## Compliance

These labs are designed for learning purposes only. For production use:

1. Review your organization's security policies
2. Implement additional security controls
3. Enable audit logging
4. Set up monitoring and alerting
5. Conduct security reviews
6. Follow compliance requirements (SOC2, HIPAA, PCI-DSS, etc.)

## Security Checklist

Before deploying:
- [ ] No credentials in code
- [ ] Encryption enabled
- [ ] Least privilege IAM policies
- [ ] Security groups properly configured
- [ ] Logging and monitoring enabled
- [ ] Cost alerts configured
- [ ] Cleanup plan in place

After completing labs:
- [ ] All resources destroyed
- [ ] Cloud console checked
- [ ] Billing verified
- [ ] No orphaned resources

## Resources

- [AWS Security Best Practices](https://aws.amazon.com/security/best-practices/)
- [GCP Security Best Practices](https://cloud.google.com/security/best-practices)
- [Azure Security Best Practices](https://docs.microsoft.com/en-us/azure/security/fundamentals/best-practices-and-patterns)
- [Terraform Security Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices/index.html)
