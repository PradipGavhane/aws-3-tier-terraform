Enterprise-Grade AWS 3-Tier Infrastructure Using Terraform

Cloud | DevOps | Infrastructure as Code | AWS

Project Overview

This project focuses on designing and automating a scalable, secure, and highly available three-tier cloud infrastructure using Terraform and AWS.

The goal is to demonstrate practical Infrastructure as Code (IaC), cloud networking, infrastructure automation, and DevOps engineering skills.

«Project status: In progress. Terraform configuration validation and the initial VPC configuration test have passed. No AWS infrastructure has been deployed.»

Target Architecture

The planned architecture consists of three layers:

1. Web Tier: Application Load Balancer to distribute incoming traffic.
2. Application Tier: EC2 instances in private subnets, with Auto Scaling.
3. Database Tier: Amazon RDS MySQL in private subnets.

Supporting AWS services include:

- Amazon VPC and subnets
- Internet Gateway and NAT Gateway
- Route Tables
- Security Groups
- Amazon S3
- AWS IAM
- Amazon CloudWatch

Technology Stack

Technology| Purpose
AWS| Cloud infrastructure
Terraform| Infrastructure as Code
Git & GitHub| Version control
PowerShell| Command-line operations
Linux| Server administration
Docker| Containerization

Project Structure

aws-3-tier-terraform/
├── terraform/
│   ├── modules/
│   │   ├── vpc/
│   │   ├── alb/
│   │   ├── ec2/
│   │   ├── iam/
│   │   ├── rds/
│   │   └── s3/
│   ├── tests/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   └── versions.tf
├── tests/
└── .gitignore

Current Progress

- [x] Terraform project structure created
- [x] AWS provider configuration added
- [x] VPC module created
- [x] Terraform configuration validation passed
- [x] Initial Terraform test passed
- [x] Git repository initialized
- [x] Initial commit created
- [x] GitHub repository published
- [ ] Complete and validate all infrastructure modules
- [ ] Complete architecture documentation
- [ ] Perform infrastructure testing
- [ ] Finalize project documentation

Important Note

This project is being developed with a zero-AWS-cost approach. The current validation and test results do not represent a live AWS deployment. Any future cloud deployment will be documented separately.

Author

Pradip Gavhane

B.Tech Computer Engineering | Cloud & DevOps Enthusiast

- GitHub: https://github.com/PradipGavhane
- LinkedIn: https://www.linkedin.com/in/pradip-gavhane

---

Building practical cloud infrastructure and automation skills through hands-on projects.