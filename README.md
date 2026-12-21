Enterprise-Grade AWS 3-Tier Infrastructure Using Terraform

A modular Infrastructure as Code (IaC) project that provisions a three-tier AWS architecture using Terraform.

The project demonstrates AWS networking, load balancing, auto scaling, database infrastructure, IAM security, storage, and monitoring.

Project Overview

This project is designed to demonstrate how a scalable and secure AWS infrastructure can be structured using Terraform modules.

Architecture: Three-Tier AWS Infrastructure
Cloud Provider: Amazon Web Services (AWS)
IaC Tool: Terraform
AWS Region: ap-south-1 (Mumbai)
Deployment Status: Configuration validated locally; AWS deployment not yet performed.

Architecture Diagram

The following diagram illustrates the planned AWS infrastructure and its component relationships.

![AWS 3-Tier Architecture](docs/architecture.png)

"View Editable Mermaid Architecture Source" (docs/architecture.mmd)

Architecture Flow

1. Internet traffic reaches the AWS environment through the Internet Gateway.
2. The Application Load Balancer receives HTTP traffic on port 80.
3. The ALB forwards requests to the target group.
4. The EC2 Auto Scaling Group manages application instances in private subnets.
5. Amazon RDS MySQL is configured in private database subnets.
6. Amazon S3 provides encrypted and versioned storage.
7. IAM provides permissions through an EC2 instance profile.
8. CloudWatch monitors CPU utilization through an alarm.

Note: Application-to-database connectivity is a planned future enhancement and is not implemented yet.

AWS Services and Technologies

Service / Tool| Purpose
Amazon VPC| Network isolation
Public and Private Subnets| Network segmentation
Internet Gateway| Internet connectivity
Application Load Balancer| Distributes HTTP traffic
EC2 Auto Scaling Group| Application instance management
Launch Template| EC2 configuration
Amazon RDS MySQL| Relational database
Amazon S3| Object storage
IAM| Identity and access management
Amazon CloudWatch| Infrastructure monitoring
Terraform| Infrastructure as Code
Git and GitHub| Version control
Mermaid| Architecture documentation

Project Structure

aws-3-tier-terraform/
│
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── versions.tf
│   ├── variables.tf
│   ├── outputs.tf
│   │
│   └── modules/
│       ├── vpc/
│       ├── alb/
│       ├── ec2/
│       ├── rds/
│       ├── s3/
│       ├── iam/
│       └── cloudwatch/
│
├── docs/
│   ├── architecture.mmd
│   └── architecture.png
│
├── .gitignore
└── README.md

Implemented Infrastructure Configuration

1. Networking

- Custom VPC with CIDR "10.0.0.0/16".
- Public and private subnets across two Availability Zones.
- Internet Gateway.
- Route tables and subnet associations.
- Security groups for ALB, EC2, and RDS.
- Optional NAT Gateway configuration, disabled by default to avoid unnecessary charges.

2. Load Balancing

- Internet-facing Application Load Balancer.
- HTTP listener on port 80.
- Target group with HTTP health checks.
- Traffic forwarding to application instances.

3. Compute

- Amazon Linux 2023 AMI data source.
- EC2 Launch Template.
- Auto Scaling Group.
- Desired capacity: 2 instances.
- Minimum capacity: 1 instance.
- Maximum capacity: 2 instances.
- User data configured to create a demo HTML page and start a Python HTTP server.

4. Database

- Amazon RDS MySQL configuration.
- Private database subnets.
- Encrypted storage.
- Single Availability Zone configuration.
- Database security group restricted to the EC2 security group.

5. Storage

- Amazon S3 bucket.
- Public access block.
- Server-side encryption.
- Bucket versioning.

6. IAM

- IAM role for EC2.
- EC2 instance profile.
- S3 access policy.

7. Monitoring

- Amazon CloudWatch CPU utilization alarm.
- Threshold configured at 80%.
- Monitoring period configured to evaluate CPU utilization.

Note: The CloudWatch alarm is configured without an SNS notification action or automatic scaling policy.

Security Configuration

Component| Access Configuration
Application Load Balancer| HTTP port 80 from the internet
EC2 Instances| HTTP port 80 from the ALB security group
RDS MySQL| Port 3306 from the EC2 security group
S3| Public access blocked
RDS Storage| Encryption enabled
IAM| EC2 instance role and S3 policy

Terraform Validation

The Terraform configuration has been initialized and validated locally.

Commands used:

terraform init
terraform fmt -recursive
terraform validate

To review the proposed infrastructure changes, use:

terraform plan

A successful local validation checks Terraform configuration syntax and consistency. It does not confirm that AWS resources have been deployed or tested at runtime.

Cost Considerations

This project is designed with cost awareness in mind.

- NAT Gateway is disabled by default.
- No AWS resources have been deployed as part of the current project work.
- Running resources such as ALB, EC2, and RDS can incur AWS charges.
- Review AWS pricing and the Terraform plan before deploying.

Important: Do not run "terraform apply" without reviewing the estimated costs and confirming the AWS budget.

Future Improvements

- Deploy and test the infrastructure in AWS.
- Verify the EC2 user-data web server at runtime.
- Verify ALB target group health.
- Configure private subnet outbound connectivity if required.
- Implement application-to-RDS connectivity.
- Add CloudWatch notifications using SNS.
- Configure CPU-based Auto Scaling policies.
- Add automated infrastructure testing and CI/CD.

Learning Outcomes

Through this project, I worked on:

- Designing a three-tier cloud architecture.
- Building reusable Terraform modules.
- Configuring AWS VPC networking.
- Implementing load balancing and auto scaling.
- Configuring IAM permissions and security groups.
- Setting up database and object storage infrastructure.
- Monitoring infrastructure using CloudWatch.
- Managing infrastructure code using Git and GitHub.

Author

Pradip Gavhane

B.Tech Computer Engineering | Cloud & DevOps Enthusiast

- GitHub: https://github.com/PradipGavhane
- LinkedIn: https://www.linkedin.com/in/pradip-gavhane

Repository

"aws-3-tier-terraform" (https://github.com/PradipGavhane/aws-3-tier-terraform)