variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
  default     = "docker-key"
}

variable "gitlab_repo" {
  description = "GitHub repository URL for the application code"
  type        = string
  default     = "https://gitlab.com/Amarnath19/docker-terraform-multiapp.git"
}

