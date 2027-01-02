resource "local_file" "ansible_inventory" {
  filename        = "${path.module}/ansible_inventory.ini"
  file_permission = "0600"

  content = templatefile("${path.module}/inventory.tftpl", {
    server_public_ip     = aws_instance.k3s_server.public_ip
    server_private_ip    = aws_instance.k3s_server.private_ip
    agent_public_ips     = aws_instance.k3s_agent[*].public_ip
    agent_private_ips    = aws_instance.k3s_agent[*].private_ip
    ssh_private_key_path = pathexpand(var.ssh_private_key_path)
  })
}