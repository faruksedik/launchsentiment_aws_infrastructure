variable "aws_region" {
  description = "AWS region to deploy infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "launchsentiment"
}

variable "key_pair_name" {
  description = "Existing EC2 key pair name"
  type        = string
  sensitive   = true
}

variable "db_username" {
  description = "RDS master username"
  type        = string
  default     = "airflow"
}

variable "db_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}

variable "allowed_ssh_ip" {
  description = "IP allowed to SSH into EC2"
  type        = string
}

variable "airflow_port" {
  description = "Airflow webserver port"
  type        = number
  default     = 8080
}