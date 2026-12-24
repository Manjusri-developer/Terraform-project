resource "aws_instance" "app_server" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name = "terraform"
  }

  vpc_security_group_ids = [var.security_group_id]

  user_data = <<-EOF
    #!/bin/bash
    export DEBIAN_FRONTEND=noninteractive
    apt-get update -y
    apt-get install -y nginx
    echo "<h1>Project deployed with Terraform</h1>" > /var/www/html/index.html
    systemctl enable --now nginx
    EOF

  user_data_replace_on_change = true

  iam_instance_profile = var.instance_profile_name

}

resource "aws_eip" "web" {
  domain   = "vpc"
  instance = aws_instance.app_server.id
}