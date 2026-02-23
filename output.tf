output "ec2_public_ip" {
  description = "Public IP of the Airflow EC2 instance"
  value       = aws_instance.airflow.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS of the Airflow EC2 instance"
  value       = aws_instance.airflow.public_dns
}

output "rds_endpoint" {
  description = "Postgres RDS endpoint"
  value       = aws_db_instance.postgres.endpoint
}

output "data_lake_bucket_name" {
  description = "S3 Data Lake bucket name"
  value       = aws_s3_bucket.data_lake.bucket
}

output "ec2_s3_role_name" {
  description = "IAM Role attached to EC2"
  value       = aws_iam_role.ec2_s3_role.name
}

output "s3_vpc_endpoint_id" {
  description = "S3 Gateway VPC Endpoint ID"
  value       = aws_vpc_endpoint.s3.id
}