terraform {
  backend "s3" {
    bucket       = "project-03-tfstate-327973843456"
    key          = "project-03/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}