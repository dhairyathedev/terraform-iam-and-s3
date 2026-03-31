resource "aws_s3_bucket_policy" "bucket1-policy" {
  bucket = aws_s3_bucket.bucket1.id
 policy = jsonencode({
  Version = "2012-10-17"
  Statement = [
    {
      Sid       = "DenyPublicAccess"
      Effect    = "Deny"
      Principal = "*"
      Action    = "s3:*"
      Resource  = [
        "arn:aws:s3:::dts-internal-practical",
        "arn:aws:s3:::dts-internal-practical/*"
      ]
      Condition = {
        StringEquals = {
          "aws:PrincipalType" = "Anonymous"
        }
      }
    }
  ]
})
}