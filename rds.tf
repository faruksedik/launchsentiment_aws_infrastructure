resource "aws_db_instance" "postgres" {
  engine               = "postgres"
  engine_version       = "15"
  instance_class       = "db.t3.micro"
  allocated_storage    = 20

  db_name              = var.project_name
  username             = var.db_username
  password             = var.db_password

  db_subnet_group_name = aws_db_subnet_group.rds.name
  availability_zone    = aws_subnet.private.availability_zone

  multi_az             = false
  publicly_accessible  = false
  skip_final_snapshot  = true

  tags = {
    Name        = "${var.project_name}-postgres"
    Environment = "dev"
  }
}
