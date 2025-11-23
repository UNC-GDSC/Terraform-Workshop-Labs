variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "multi-tier-app"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "asg_min_size" {
  description = "Minimum number of instances"
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Maximum number of instances"
  type        = number
  default     = 6
}

variable "asg_desired_capacity" {
  description = "Desired number of instances"
  type        = number
  default     = 3
}
