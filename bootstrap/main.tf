provider "aws" {
  region = "ap-south-1"
}

locals {
  # format: repo:USER@OWNER_ID/REPO@REPO_ID
  repo    = "repo:Manjusri-developer@179848045/Terraform-project@1508256853"
  account = data.aws_caller_identity.current.account_id
  bucket  = "arn:aws:s3:::project-03-*"
  role    = "arn:aws:iam::${local.account}:role/project-03-ec2-role"
  profile = "arn:aws:iam::${local.account}:instance-profile/project-03-ec2-profile"
}

data "aws_caller_identity" "current" {}

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]
}

resource "aws_iam_role" "deploy" {
  name = "gha-deploy-project-03"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRoleWithWebIdentity"
      Principal = { Federated = aws_iam_openid_connect_provider.github.arn }
      Condition = {
        StringEquals = {
          "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
          "token.actions.githubusercontent.com:sub" = [
            "${local.repo}:ref:refs/heads/main",
            "${local.repo}:environment:production"
          ]
        }
      }
    }]
  })
}

resource "aws_iam_role_policy" "deploy" {
  name = "terraform-deploy"
  role = aws_iam_role.deploy.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Action    = "ec2:*"
        Resource  = "*"
        Condition = { StringEquals = { "aws:RequestedRegion" = "ap-south-1" } }
      },
      {
        Effect   = "Allow"
        Action   = "s3:*"
        Resource = [local.bucket, "${local.bucket}/*"]
      },
      {
        Effect   = "Allow"
        Action   = "iam:*"
        Resource = [local.role, local.profile]
      }
    ]
  })
}

output "role_arn" {
  value = aws_iam_role.deploy.arn
}