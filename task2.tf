resource "aws_iam_policy" "S3FullAcessInternalPractical" {
  name        = "S3FullAcessInternalPractical"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
        {
            Action = [
                "s3:*"
            ]
            Effect = "Allow"
            Resource = "*"
        }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "adminUser" {
    policy_arn = aws_iam_policy.S3FullAcessInternalPractical.arn
    user = aws_iam_user.adminUser.name
}

resource "aws_iam_policy" "S3LimitedAccessInternalPractical" {
  name = "S3LimitedAccessInternalPractical"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
        {
            Effect = "Allow"
            Action = ["s3:PutObject", "s3:GetObject"]
            Resource = "arn:aws:s3:::dts-internal-practical/*"
        },
        {
            Effect = "Allow"
            Action = ["s3:ListBucket"]
            Resource = "arn:aws:s3:::dts-internal-practical"
        }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "limitedUser" {
    policy_arn = aws_iam_policy.S3LimitedAccessInternalPractical.arn
    user = aws_iam_user.limitedUser.name
}

