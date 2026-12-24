variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "subnet_cidrs" {
  description = "CIDR blocks of the public subnets"
  type        = list(string)
}