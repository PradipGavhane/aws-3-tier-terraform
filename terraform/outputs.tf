output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the created VPC"
  value       = module.vpc.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of private subnets"
  value       = module.vpc.private_subnet_ids
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = module.vpc.public_route_table_id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = module.vpc.private_route_table_id
}

output "alb_security_group_id" {
  description = "ALB security group ID"
  value       = module.vpc.alb_security_group_id
}

output "ec2_security_group_id" {
  description = "EC2 security group ID"
  value       = module.vpc.ec2_security_group_id
}

output "rds_security_group_id" {
  description = "RDS security group ID"
  value       = module.vpc.rds_security_group_id
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.alb.alb_dns_name
}

output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = module.alb.alb_arn
}

output "target_group_arn" {
  description = "ALB target group ARN"
  value       = module.alb.target_group_arn
}

output "listener_arn" {
  description = "ALB listener ARN"
  value       = module.alb.listener_arn
}

output "ec2_instance_id" {
  description = "EC2 application server ID"
  value       = module.ec2.instance_id
}

output "ec2_private_ip" {
  description = "Private IP address of EC2"
  value       = module.ec2.private_ip
}

output "ec2_ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  value       = module.ec2.ami_id
}

output "db_instance_id" {
  description = "RDS database instance ID"
  value       = module.rds.db_instance_id
}

output "db_endpoint" {
  description = "RDS database connection endpoint"
  value       = module.rds.db_endpoint
}

output "db_address" {
  description = "RDS database hostname"
  value       = module.rds.db_address
}

output "db_port" {
  description = "RDS database port"
  value       = module.rds.db_port
}

output "s3_bucket_id" {
  description = "S3 bucket ID"
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = module.s3.bucket_arn
}

output "s3_bucket_domain_name" {
  description = "S3 bucket domain name"
  value       = module.s3.bucket_domain_name
}

output "iam_role_arn" {
  description = "EC2 IAM role ARN"
  value       = module.iam.iam_role_arn
}

output "instance_profile_name" {
  description = "EC2 IAM instance profile name"
  value       = module.iam.instance_profile_name
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = module.iam.iam_role_name
}