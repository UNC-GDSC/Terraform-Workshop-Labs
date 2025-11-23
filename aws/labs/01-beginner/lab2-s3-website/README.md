# Lab 2: S3 Static Website

## 🎯 Objectives

By the end of this lab, you will:
- Create and configure an S3 bucket
- Enable static website hosting
- Configure bucket policies for public access
- Upload website files using Terraform
- Access your website via S3 endpoint

## ⏱️ Estimated Time
30-45 minutes

## 💰 Cost Estimate
~$0.01/month for storage + minimal data transfer costs

## 📋 Prerequisites

- AWS account
- Terraform installed (>= 1.0)
- Basic understanding of HTML/CSS

## 🏗️ Architecture

```
┌─────────────────────────────────────┐
│         AWS S3                      │
│  ┌──────────────────────────────┐  │
│  │  S3 Bucket                   │  │
│  │  - Static Website Hosting    │  │
│  │  - Public Read Access        │  │
│  │  - index.html                │  │
│  │  - error.html                │  │
│  └──────────────────────────────┘  │
└─────────────────────────────────────┘
         ↓
    Internet Users
```

## 📝 Instructions

### Step 1: Understand the Configuration

Review the Terraform files to see how we:
- Create an S3 bucket with website hosting enabled
- Configure bucket policies for public access
- Upload HTML files using Terraform

### Step 2: Create Your Variables File

```bash
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars
```

Update the bucket name (must be globally unique):
```hcl
bucket_name = "my-unique-terraform-website-12345"
```

### Step 3: Create Website Files

The lab includes sample HTML files. View them:
```bash
cat website/index.html
cat website/error.html
```

Feel free to customize these files!

### Step 4: Deploy the Website

```bash
# Initialize Terraform
terraform init

# Review the plan
terraform plan

# Apply the configuration
terraform apply
```

### Step 5: Access Your Website

```bash
# Get the website URL
terraform output website_url

# Open in browser or use curl
curl $(terraform output -raw website_url)
```

### Step 6: Test Error Page

```bash
# Try accessing a non-existent page
curl $(terraform output -raw website_url)/nonexistent.html
```

### Step 7: Update Website Content

Modify `website/index.html`:
```html
<h1>Updated: My Terraform Website!</h1>
<p>This content was updated and redeployed.</p>
```

Apply changes:
```bash
terraform apply
```

Verify update in browser.

### Step 8: Clean Up

```bash
terraform destroy
```

Note: S3 bucket must be empty to destroy. Terraform handles this automatically.

## ✅ Validation

1. **Bucket Exists**
   ```bash
   aws s3 ls | grep $(terraform output -raw bucket_name)
   ```

2. **Website Accessible**
   ```bash
   curl -I $(terraform output -raw website_url)
   # Should return HTTP 200 OK
   ```

3. **Files Uploaded**
   ```bash
   aws s3 ls s3://$(terraform output -raw bucket_name)/
   ```

## 🎓 Key Concepts Learned

### S3 Bucket Configuration
- **Bucket naming**: Must be globally unique, DNS-compliant
- **Static website hosting**: Index and error document configuration
- **Bucket policies**: JSON-based access control
- **Public access settings**: Block public access configuration

### Terraform Features
- **Resource dependencies**: Implicit dependencies between resources
- **File uploads**: Using `aws_s3_object` resource
- **Content types**: Setting MIME types for web files
- **Bucket policies**: Using `jsonencode()` for policies

## 🔍 Explore Further

### Experiment 1: Add CSS Styling

Create `website/style.css`:
```css
body {
  font-family: Arial, sans-serif;
  max-width: 800px;
  margin: 50px auto;
  padding: 20px;
  background-color: #f0f0f0;
}

h1 {
  color: #333;
  border-bottom: 3px solid #007bff;
}
```

Update the Terraform configuration to upload CSS file and reference it in HTML.

### Experiment 2: Add Multiple Pages

Create additional pages (about.html, contact.html) and upload them.

### Experiment 3: Versioning

Enable bucket versioning:
```hcl
versioning {
  enabled = true
}
```

Make changes to files and see how versions are maintained.

### Experiment 4: Logging

Enable access logging to track website visitors:
```hcl
logging {
  target_bucket = aws_s3_bucket.logs.id
  target_prefix = "access-logs/"
}
```

## 🐛 Troubleshooting

### Issue: 403 Forbidden

**Cause**: Bucket policy not allowing public access

**Solution**:
```bash
# Verify bucket policy
aws s3api get-bucket-policy --bucket $(terraform output -raw bucket_name)

# Check public access block settings
aws s3api get-public-access-block --bucket $(terraform output -raw bucket_name)
```

### Issue: Bucket Name Already Exists

**Cause**: Bucket names must be globally unique

**Solution**: Choose a different, unique bucket name in `terraform.tfvars`

### Issue: Website Returns XML Instead of HTML

**Cause**: Accessing bucket URL instead of website endpoint

**Solution**: Use the website endpoint URL from `terraform output website_url`

## 📚 Additional Resources

- [S3 Static Website Hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
- [S3 Bucket Policies](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucket-policies.html)
- [Terraform AWS S3 Bucket](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket)

## ⏭️ Next Steps

Continue to [Lab 3: VPC Basics](../lab3-vpc-basics/README.md) to learn about networking in AWS.

---

**Great job! 🎉** You've hosted your first static website on AWS!
