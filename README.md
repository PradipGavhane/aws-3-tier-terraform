Enterprise-Grade AWS 3-Tier Infrastructure Using Terraform

Cloud | DevOps | AWS | Infrastructure as Code

1. Project Overview

This project demonstrates the design and automation of a modular AWS 3-Tier infrastructure using Terraform.

The infrastructure is organized into reusable Terraform modules and designed around networking, application load balancing, compute scaling, database storage, access management, and monitoring.

The project follows a zero-AWS-cost development approach. Terraform configuration has been validated locally; no AWS infrastructure has been deployed.

2. Architecture

The infrastructure is designed around three main tiers:

1. Web Tier: Application Load Balancer distributes incoming HTTP traffic.
2. Application Tier: EC2 instances managed through an Auto Scaling Group in private subnets.
3. Database Tier: Amazon RDS MySQL configured in private subnets.

Supporting AWS services include VPC, IAM, S3, and CloudWatch.

Architecture Flow

                         INTERNET
                            |
                            |
                   Internet Gateway
                            |
                            |
              Application Load Balancer
                     (Public Subnets)
                            |
                            |
                      Target Group
                       (HTTP: 80)
                            |
                            |
                EC2 Auto Scaling Group
                    (Private Subnets)
                            |
                            |
                     Amazon RDS
                    (Private Subnets)
                      MySQL: 3306


              SUPPORTING AWS SERVICES

              IAM        - Access Management
              S3         - Object Storage
              CloudWatch - CPU Monitoring

3. Technology Stack

Technology| Purpose
AWS| Cloud infrastructure
Terraform| Infrastructure as Code
Amazon VPC| Network isolation
EC2| Application compute
Application Load Balancer| Traffic distribution
Auto Scaling Group| Compute capacity management
RDS MySQL| Relational database
S3| Object storage
IAM| Identity and access management
CloudWatch| Infrastructure monitoring
Git & GitHub| Version control
PowerShell| Command-line operations
Linux| Server administration
Python| Demo HTTP web server

4. Terraform Module Structure

aws-3-tier-terraform/
|
|-- terraform/
|   |
|   |-- modules/
|   |   |
|   |   |-- vpc/
|   |   |   |-- main.tf
|   |   |   |-- variables.tf
|   |   |   |-- outputs.tf
|   |   |
|   |   |-- alb/
|   |   |   |-- main.tf
|   |   |   |-- variables.tf
|   |   |   |-- outputs.tf
|   |   |
|   |   |-- ec2/
|   |   |   |-- main.tf
|   |   |   |-- variables.tf
|   |   |   |-- outputs.tf
|   |   |
|   |   |-- rds/
|   |   |   |-- main.tf
|   |   |   |-- variables.tf
|   |   |   |-- outputs.tf
|   |   |
|   |   |-- s3/
|   |   |   |-- main.tf
|   |   |   |-- variables.tf
|   |   |   |-- outputs.tf
|   |   |
|   |   |-- iam/
|   |   |   |-- main.tf
|   |   |   |-- variables.tf
|   |   |   |-- outputs.tf
|   |   |
|   |   |-- cloudwatch/
|   |       |-- main.tf
|   |       |-- variables.tf
|   |
|   |-- main.tf
|   |-- variables.tf
|   |-- outputs.tf
|   |-- providers.tf
|   |-- versions.tf
|
|-- README.md
|-- .gitignore

5. Implemented Configuration

Networking

- Modular Amazon VPC configuration.
- Public and private subnets across two Availability Zones.
- Internet Gateway.
- Public and private route tables.
- Security Groups for ALB, EC2 and RDS.
- Optional NAT Gateway, disabled by default to avoid NAT Gateway charges.

Load Balancing

- Application Load Balancer.
- Public-facing HTTP listener on port 80.
- Target Group forwarding traffic to EC2 instances.
- HTTP health check using "/" with expected status code 200.

Compute

- Amazon Linux 2023 AMI lookup.
- EC2 Launch Template.
- Auto Scaling Group.
- Desired capacity of two instances, with a minimum of one and maximum of two.
- EC2 user data for application bootstrap.
- Python-based demo HTTP web server.
- Custom systemd service configured to start the demo web server automatically.

Database

- Amazon RDS MySQL configuration.
- 20 GB gp3 storage.
- Private DB subnet group.
- Public accessibility disabled.
- Storage encryption enabled.
- One-day backup retention.
- Database credentials provided through Terraform variables.

Storage

- Amazon S3 bucket.
- S3 public access block.
- Server-side encryption.
- Bucket versioning.

Identity and Access Management

- IAM role for EC2.
- EC2 instance profile.
- S3 access policy.

Monitoring

- Amazon CloudWatch CPU utilization alarm.
- CPU threshold of 80%.
- Two evaluation periods.
- Auto Scaling Group metric dimension.
- Missing data treated as not breaching.

6. Security Configuration

The project uses security groups to control communication between infrastructure tiers.

Security Group| Inbound Access| Source
ALB| HTTP port 80| Internet
EC2| HTTP port 80| ALB Security Group
RDS| MySQL port 3306| EC2 Security Group

Additional security considerations:

- EC2 instances are placed in private subnets.
- RDS is not publicly accessible.
- S3 public access is blocked.
- RDS storage encryption is enabled.
- Database password is configured as a sensitive Terraform variable.

Note: Terraform sensitive variables are not encrypted in Terraform state. State files must be protected and excluded from GitHub.

7. Validation and Version Control

The following development and validation activities have been completed:

Command| Purpose
"terraform init"| Initialize Terraform and download providers
"terraform fmt -recursive"| Format Terraform configuration
"terraform validate"| Validate Terraform configuration
"terraform graph"| Generate infrastructure dependency graph
"git diff --check"| Check whitespace errors
"git status"| Check working tree status
"git push origin master"| Push committed changes to GitHub

Terraform validation completed successfully.

Git milestones include:

- VPC configuration and outputs.
- EC2 Auto Scaling and CloudWatch monitoring.
- Project README documentation.
- EC2 demo web server bootstrap.

8. Cost and Deployment Considerations

This project is being developed without deploying paid AWS infrastructure.

Important considerations:

- NAT Gateway is disabled by default.
- EC2, ALB, RDS and CloudWatch resources may incur charges when deployed.
- Private EC2 instances currently have no NAT Gateway or configured outbound VPC endpoints.
- The demo application bootstrap has been configured but not runtime-tested on Amazon Linux.
- AWS deployment and live infrastructure testing have not been performed.

Always review AWS pricing and resource configuration before deployment.

9. Future Improvements

- Verify EC2 user-data execution on Amazon Linux 2023.
- Test application health checks with a deployed ALB.
- Configure private subnet outbound connectivity where required.
- Integrate the application with the RDS database.
- Implement CPU-based Auto Scaling policies.
- Add SNS notifications for CloudWatch alarms.
- Implement automated infrastructure testing.
- Improve monitoring and alerting.
- Perform cost-aware deployment testing when a suitable budget is available.

10. Author

Pradip Gavhane

B.Tech Computer Engineering | Cloud & DevOps

- GitHub: https://github.com/PradipGavhane
- LinkedIn: https://www.linkedin.com/in/Pradip-Gavhane

Project Repository:
https://github.com/PradipGavhane/aws-3-tier-terraform

---

Building practical cloud infrastructure and automation skills through hands-on projects.