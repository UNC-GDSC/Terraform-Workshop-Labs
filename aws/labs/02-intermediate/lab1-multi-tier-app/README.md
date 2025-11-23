# Lab 1: Multi-Tier Web Application

## 🎯 Objectives

Deploy a production-ready multi-tier web application with:
- Application Load Balancer (ALB)
- Auto Scaling Group across multiple AZs
- RDS database in private subnets
- Bastion host for secure access
- CloudWatch monitoring and alarms

## ⏱️ Estimated Time
2-3 hours

## 💰 Cost Estimate
~$1-2/hour (destroy immediately after lab)

## 🏗️ Architecture

```
                        Internet
                           │
                    ┌──────▼──────┐
                    │     ALB     │
                    │  (Public)   │
                    └─────┬───────┘
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                 │
   ┌────▼────┐      ┌────▼────┐      ┌────▼────┐
   │Web Tier │      │Web Tier │      │Web Tier │
   │  (ASG)  │      │  (ASG)  │      │  (ASG)  │
   │  AZ-1   │      │  AZ-2   │      │  AZ-3   │
   └────┬────┘      └────┬────┘      └────┬────┘
        │                │                 │
        └────────────────┼─────────────────┘
                         │
                    ┌────▼────┐
                    │   RDS   │
                    │(Multi-AZ)│
                    └─────────┘
```

## 📝 Key Features

- High availability across 3 availability zones
- Auto-scaling based on CPU utilization
- SSL/TLS termination at load balancer
- Encrypted RDS database
- Security groups with least privilege
- CloudWatch monitoring and SNS alerts
- Systems Manager for instance access (no bastion needed)

## ✅ Validation

The lab includes automated tests:
```bash
terraform output alb_dns
curl https://$(terraform output -raw alb_dns)
```

## 📚 Technologies

- Application Load Balancer
- Auto Scaling Groups
- RDS Multi-AZ
- CloudWatch
- Systems Manager
- SNS

---

See `main.tf` for complete implementation.
