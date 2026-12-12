resource "linode_firewall" "vm" {
  label           = var.name
  inbound_policy  = "DROP"
  outbound_policy = "ACCEPT"
  inbound {
    label    = "ssh"
    action   = "ACCEPT"
    protocol = "TCP"
    ports    = "22"
    ipv4     = [var.ssh_cidr]
  }
  lifecycle {
    precondition {
      condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
      error_message = "SSH는 확인된 IPv4 /32에서만 허용합니다."
    }
  }
}
resource "linode_instance" "vm" {
  label           = var.name
  region          = var.region
  type            = var.instance_type
  image           = "linode/ubuntu24.04"
  authorized_keys = [var.ssh_public_key]
  firewall_id     = linode_firewall.vm.id
  backups_enabled = false
}
output "public_ip" { value = linode_instance.vm.ipv4 }
