resource "hcloud_ssh_key" "vm" {
  name       = var.name
  public_key = var.ssh_public_key
}
resource "hcloud_firewall" "vm" {
  name = var.name
  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "22"
    source_ips = [var.ssh_cidr]
  }
  lifecycle {
    precondition {
      condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
      error_message = "SSH는 확인된 IPv4 /32에서만 허용합니다."
    }
  }
}
resource "hcloud_server" "vm" {
  name         = var.name
  location     = var.location
  server_type  = var.server_type
  image        = "ubuntu-24.04"
  ssh_keys     = [hcloud_ssh_key.vm.id]
  firewall_ids = [hcloud_firewall.vm.id]
  backups      = false
  public_net {
    ipv4_enabled = true
    ipv6_enabled = false
  }
}
output "public_ip" { value = hcloud_server.vm.ipv4_address }
