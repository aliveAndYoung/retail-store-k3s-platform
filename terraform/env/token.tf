resource "random_password" "k3s_token" {
  length  = 32
  special = false
}

resource "local_file" "ansible_vars" {
  filename        = "${path.module}/ansible_vars.yml"
  file_permission = "0600"

  content = yamlencode({
    k3s_token = random_password.k3s_token.result
  })
}