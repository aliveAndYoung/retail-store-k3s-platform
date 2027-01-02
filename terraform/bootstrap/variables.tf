variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "retail-store-k3s-on-aws-ec2"
}

variable "github_owner" {
  description = "GitHub repository owner"
  type        = string
  default     = "aliveAndYoung"
}

variable "github_repository" {
  description = "GitHub repository name"
  type        = string
  default     = "retail-store-k3s-platform"
}