###########################################################
# EC2 Outputs
###########################################################

# Public IP of the EC2 instance
output "ec2_public_ip" {
  value       = aws_instance.web.public_ip
  description = "The public IP address of the EC2 instance"
}

# EC2 instance ID
output "ec2_instance_id" {
  value       = aws_instance.web.id
  description = "The ID of the EC2 instance"
}

###########################################################
# RDS Outputs
###########################################################

# RDS endpoint (useful to connect to the database)
output "rds_endpoint" {
  value       = aws_db_instance.mysql.endpoint
  description = "The endpoint of the MySQL RDS instance"
}

# RDS instance ID
output "rds_instance_id" {
  value       = aws_db_instance.mysql.id
  description = "The ID of the MySQL RDS instance"
}

###########################################################
# S3 Outputs
###########################################################

# S3 bucket name
output "s3_bucket_name" {
  value       = aws_s3_bucket.bucket.bucket
  description = "The name of the S3 bucket"
}

# S3 bucket ARN
output "s3_bucket_arn" {
  value       = aws_s3_bucket.bucket.arn
  description = "The ARN of the S3 bucket"
}

###########################################################
# VPC & Networking Outputs
###########################################################

# VPC ID
output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the main VPC"
}

# Public Subnet IDs
output "public_subnet_ids" {
  value       = [aws_subnet.public1.id, aws_subnet.public2.id]
  description = "List of public subnet IDs"
}

# Security Group ID for EC2
output "ec2_security_group_id" {
  value       = aws_security_group.ec2_sg.id
  description = "Security group ID attached to EC2 instance"
}