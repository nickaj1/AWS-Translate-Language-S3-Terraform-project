// Terraform main resource file for AWS Translate/S3 project


resource "aws_s3_bucket" "request_bucket" {
  bucket = "request-bucket-boanic15"
}

resource "aws_s3_bucket_lifecycle_configuration" "request_bucket_lifecycle" {
  bucket = aws_s3_bucket.request_bucket.id

  rule {
    id     = "expire-objects"
    status = "Enabled"
    filter {
      prefix = ""
    }
    expiration {
      days = 30
    }
  }
}

resource "aws_s3_bucket" "response_bucket" {
  bucket = "response-bucket-nicboanic144"
}

resource "aws_s3_bucket_lifecycle_configuration" "response_bucket_lifecycle" {
  bucket = aws_s3_bucket.response_bucket.id

  rule {
    id     = "expire-objects"
    status = "Enabled"
    filter {
      prefix = ""
    }
    expiration {
      days = 30
    }
  }
}
