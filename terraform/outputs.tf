output "ec2_public_ip" {
  value       = aws_instance.docker_ec2.public_ip
  description = "Public IP of Docker EC2 instance"
}

output "ec2_public_dns" {
  value       = aws_instance.docker_ec2.public_dns
  description = "Public DNS of Docker EC2 instance"
}

output "app_urls" {
  value = {
    java   = "http://${aws_instance.docker_ec2.public_ip}:8080"
    python = "http://${aws_instance.docker_ec2.public_ip}:8081"
    go     = "http://${aws_instance.docker_ec2.public_ip}:8082"
    node   = "http://${aws_instance.docker_ec2.public_ip}:8083"
  }
  description = "URLs to access each application"
}

