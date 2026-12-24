# Project 03: AWS Infrastructure Automation with Terraform and GitHub Actions

## Workflow
Push -> Format -> Init -> Validate -> Plan -> Artifact -> Approval -> Apply -> Outputs -> Validation

## Structure
- bootstrap/ - one-time setup of GitHub OIDC and the deploy role (run locally)
- modules/networking - VPC, subnets, internet gateway, routes, security group
- modules/compute - EC2 with Nginx, Elastic IP
- Root - S3 bucket, IAM role, variables, outputs, S3 backend with locking

## Security
No stored AWS keys (OIDC). The EC2 role can only read the project bucket.
Limitation: the deploy role is broader than strict least privilege.

## Application URL
http://13.206.60.232/