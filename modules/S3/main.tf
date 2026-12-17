resource "aws_s3_bucket" "data_lake" {
  bucket        = var.bucket_name
  force_destroy = true
  tags = { Project = "student-pipeline-new-ismaeel" }
}

resource "aws_s3_bucket_notification" "eventbridge" {
  bucket      = aws_s3_bucket.data_lake.id
  eventbridge = true
}