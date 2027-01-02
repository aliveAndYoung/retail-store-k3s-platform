variable "aws_region" {
  description = "AWS region used for the ephemeral cluster"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Name used for AWS tags and resources"
  type        = string
  default     = "retail-store-k3s"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "ssh_allowed_cidr" {
  description = "Public CIDR allowed to connect over SSH"
  type        = string
  # not ideal but will leave it for now
  default = "0.0.0.0/0"
}

variable "k3s_api_allowed_cidr" {
  description = "Public CIDR allowed to connect to the Kubernetes API"
  type        = string
  default     = "0.0.0.0/0"
}


variable "ec2_key_pair_name" {
  description = "Existing AWS EC2 key pair used to access the cluster"
  type        = string
  default     = "retail-store-k3s-2027"
}

variable "worker_count" {
  description = "Number of k3s worker nodes"
  type        = number
  default     = 3

  validation {
    condition     = var.worker_count >= 2 && var.worker_count <= 3
    error_message = "worker_count must be either 2 or 3."
  }
}

variable "ssh_private_key_path" {
  description = "Path to the local SSH private key used by Ansible"
  type        = string
  default     = "~/.ssh/retail-store-k3s-2027.pem"
}
