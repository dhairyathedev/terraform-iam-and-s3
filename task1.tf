terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.38.0"
    }
  }
}


provider "aws" {
  region = "ap-south-1"
  profile = "ac-internal"
}

resource "aws_iam_user" "adminUser" {
  name = "AdminUser"

  tags = {
    identifier = var.identifier
  }
}

resource "aws_iam_user" "limitedUser" {
  name = "LimitedUser"

  tags = {
    identifier = var.identifier
  }
}

resource "aws_iam_user_policy_attachment" "adminPriviledges" {
    user = aws_iam_user.adminUser.name
    policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

# resource "aws_iam_user_policy_attachment" "limitedPriviledges" {
#     user = aws_iam_user.limitedUser.name
#     policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
# }

resource "aws_iam_access_key" "adminUser" {
  user = aws_iam_user.adminUser.name
}

resource "aws_iam_access_key" "limitedUser" {
    user = aws_iam_user.limitedUser.name
}

resource "aws_iam_account_password_policy" "default" {
  minimum_password_length = 8
  require_lowercase_characters = true
  require_uppercase_characters = true
  require_numbers = true
  require_symbols = true
}



resource "aws_iam_user_login_profile" "adminUser" {
  user = aws_iam_user.adminUser.name
  password_reset_required = true
  depends_on = [ aws_iam_account_password_policy.default ]
}

resource "aws_iam_user_login_profile" "limitedUser" {
    user = aws_iam_user.limitedUser.name
    password_reset_required = true

    depends_on = [ aws_iam_account_password_policy.default ]
}

# output
output "adminUserAccessKey" {
  value = aws_iam_access_key.adminUser.id
}

output "adminUserSecretKey" {
  value = aws_iam_access_key.adminUser.secret
  sensitive = true
}

output "limitedUserAccessKey" {
  value = aws_iam_access_key.limitedUser.id
}

output "limitedUserSecretKey" {
  value = aws_iam_access_key.limitedUser.secret
  sensitive = true
}