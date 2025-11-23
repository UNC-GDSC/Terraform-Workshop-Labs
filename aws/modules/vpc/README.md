# AWS VPC Module

Reusable Terraform module for creating AWS VPC with public and private subnets.

## Features

- Creates VPC with customizable CIDR
- Configurable number of public and private subnets
- Multi-AZ support
- Optional NAT Gateway for private subnets
- Internet Gateway for public subnets
- Proper route tables and associations

## Usage

```hcl
module "vpc" {
  source = "../../modules/vpc"

  name                 = "my-app"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_count = 3
  private_subnet_count = 3
  enable_nat_gateway  = true
  nat_gateway_count   = 3

  tags = {
    Environment = "production"
    Project     = "my-app"
  }
}
```

## Examples

### Basic VPC (Public Subnets Only)

```hcl
module "vpc" {
  source = "../../modules/vpc"

  name                 = "simple-vpc"
  public_subnet_count  = 2
  private_subnet_count = 0
}
```

### Production VPC (Multi-AZ with NAT)

```hcl
module "vpc" {
  source = "../../modules/vpc"

  name                 = "prod-vpc"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_count  = 3
  private_subnet_count = 3
  enable_nat_gateway   = true
  nat_gateway_count    = 3  # One per AZ for HA
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Name prefix for resources | string | - | yes |
| vpc_cidr | CIDR block for VPC | string | "10.0.0.0/16" | no |
| public_subnet_count | Number of public subnets | number | 3 | no |
| private_subnet_count | Number of private subnets | number | 3 | no |
| enable_nat_gateway | Enable NAT Gateway | bool | false | no |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | VPC ID |
| public_subnet_ids | List of public subnet IDs |
| private_subnet_ids | List of private subnet IDs |
| nat_gateway_ids | List of NAT Gateway IDs |
