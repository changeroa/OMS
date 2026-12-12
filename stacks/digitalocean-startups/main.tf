resource "digitalocean_ssh_key" "vm" {
  name       = var.name
  public_key = var.ssh_public_key
}
resource "digitalocean_firewall" "vm" {
  name = var.name
  tags = [digitalocean_tag.vm.name]
  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = [var.ssh_cidr]
  }
  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0"]
  }
  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0"]
  }
  lifecycle {
    precondition {
      condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
      error_message = "SSH는 확인된 IPv4 /32에서만 허용합니다."
    }
  }
}
resource "digitalocean_tag" "vm" { name = var.name }
resource "digitalocean_droplet" "vm" {
  name       = var.name
  region     = var.region
  size       = var.size
  image      = "ubuntu-24-04-x64"
  ssh_keys   = [digitalocean_ssh_key.vm.fingerprint]
  tags       = [digitalocean_tag.vm.name]
  backups    = false
  depends_on = [digitalocean_firewall.vm]
}
output "public_ip" { value = digitalocean_droplet.vm.ipv4_address }
