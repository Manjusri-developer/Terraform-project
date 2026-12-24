output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.app_server.id
}

output "elastic_ip" {
  description = "Elastic IP of the web server"
  value       = aws_eip.web.public_ip
}