Enterprise-Grade AWS 3-Tier Infrastructure Using Terraform

Cloud | DevOps | AWS | Infrastructure as Code

1. Project Overview

This project demonstrates the design and automation of a modular AWS 3-tier infrastructure using Terraform.

The infrastructure is organized into reusable Terraform modules and designed around networking, application load balancing, compute scaling, database storage, access management, and monitoring.

The project follows a zero-AWS-cost development approach. Terraform configuration has been validated locally; no AWS infrastructure has been deployed.

2. Architecture

The architecture consists of three main tiers:

1. Web Tier: Application Load Balancer distributes incoming HTTP traffic.
2. Application Tier: EC2 instances managed through an Auto Scaling Group in private subnets.
3. Database Tier: Amazon RDS MySQL configured in private subnets.

Supporting AWS services include VPC, IAM, S3, and CloudWatch.

Architecture Flow

                       INTERNET
                          |
                   Internet Gateway
                          |
              Application Load Balancer
                    (Public Subnets)
                          |
                     Target Group
                          |
                EC2 Auto Scaling Group
                   (Private Subnets)
                          |
                    Amazon RDS
                   (Private Subnets)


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
Auto Scaling| Compute capacity management
RDS MySQL| Relational database
S3| Object storage
IAM| Identity and access management
CloudWatch| Infrastructure monitoring
Git & GitHub| Version control
PowerShell| Command-line operations
Linux| Server administration
Docker| Containerization

4. Terraform Module Structure

aws-3-tier-terraform/
|
|-- terraform/
|   |
|   |-- modules/
|   |   |-- vpc/
|   |   |-- alb/
|   |   |-- ec2/
|   |   |-- rds/
|   |   |-- s3/
|   |   |-- iam/
|   |   |-- cloudwatch/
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
- Public and private subnets.
- Internet Gateway.
- Public and private route tables.
- Security Groups.
- Optional NAT Gateway, disabled by default.

Load Balancing

- Application Load Balancer.
- Target Group.
- HTTP Listener.
- Integration with the EC2 Auto Scaling Group.

Compute

- Amazon Linux 2023 AMI lookup.
- EC2 Launch Template.
- Auto Scaling Group.
- Two desired EC2 instances, with a minimum of one and maximum of two.

Database

- Amazon RDS MySQL configuration.
- Database subnet group.
- Private database networking.

Storage

- Amazon S3 bucket.
- S3 public access block.
- Server-side encryption.
- Bucket versioning.

Identity and Access Management

- IAM role.
- EC2 instance profile.
- S3 access policy.

Monitoring

- Amazon CloudWatch CPU utilization alarm.
- Alarm threshold of 80%.
- Two evaluation periods.
- Auto Scaling Group metric dimension.

6. Validation and Version Control

The following local checks have been completed:

Command| Result
"terraform init"| Successful
"terraform fmt -recursive"| Completed
"terraform validate"| Successful
"terraform graph"| CloudWatch dependency verified
"git diff --check"| No whitespace errors
"git status"| Clean working tree

Git milestones have been committed, including the VPC configuration updates and EC2 Auto Scaling with CloudWatch monitoring.

Note: Local validation confirms Terraform configuration consistency. It does not confirm successful deployment or runtime operation on AWS.

7. Cost and Deployment Considerations

This project is being developed without deploying paid AWS infrastructure.

Important considerations:

- NAT Gateway is disabled by default.
- ALB, EC2, RDS and CloudWatch resources may incur charges when deployed.
- Private EC2 instances currently have no NAT Gateway or configured outbound VPC endpoints.
- Application installation and bootstrapping still need to be completed before the ALB can serve a working application.
- AWS deployment and live infrastructure testing have not been performed.

Always review AWS pricing and resource configuration before deployment.

8. Future Improvements

- Complete application bootstrap and health-check configuration.
- Review private subnet connectivity.
- Implement automated infrastructure testing.
- Improve monitoring and alert notifications.
- Add CPU-based Auto Scaling policies.
- Complete architecture diagrams and deployment documentation.
- Perform cost-aware deployment testing when a suitable budget is available.

9. Author

Pradip Gavhane

B.Tech Computer Engineering | Cloud & DevOps

- GitHub: https://github.com/PradipGavhane
- LinkedIn: https://www.linkedin.com/in/pradip-gavhane

---

Building practical cloud infrastructure and automation skills through hands-on projects.