resource "aws_s3_bucket" "bucket1" {
    bucket = "dts-internal-practical"

    tags = {
      Name = "dts-internal-practical"
      identifier = var.identifier
    }
}

resource "aws_s3_bucket_versioning" "bucket1" {
    bucket = aws_s3_bucket.bucket1.id
    versioning_configuration {
      status = "Enabled"
    }
}