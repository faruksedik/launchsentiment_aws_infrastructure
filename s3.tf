resource "aws_s3_bucket" "data_lake" {
  bucket = "${var.project_name}-data-lake"

  tags = {
    Name        = "${var.project_name}-data-lake"
    Environment = "dev"
    Purpose     = "data-engineering"
  }
}


resource "aws_s3_object" "raw_gz" {
  bucket = aws_s3_bucket.data_lake.id
  key    = "raw_gz_files/"
}


resource "aws_s3_object" "extracted_parquet" {
  bucket = aws_s3_bucket.data_lake.id
  key    = "extracted_parquet_files/"
}


resource "aws_s3_object" "processed_parquet" {
  bucket = aws_s3_bucket.data_lake.id
  key    = "processed_parquet_files/"
}
