output "k3s_server_public_ip" {
  description = "Public IP address of the k3s server"
  value       = aws_instance.k3s_server.public_ip
}

output "k3s_server_private_ip" {
  description = "Private IP address of the k3s server"
  value       = aws_instance.k3s_server.private_ip
}

output "k3s_agent_public_ips" {
  description = "Public IP addresses of the k3s agents"
  value       = aws_instance.k3s_agent[*].public_ip
}

output "k3s_agent_private_ips" {
  description = "Private IP addresses of the k3s agents"
  value       = aws_instance.k3s_agent[*].private_ip
}