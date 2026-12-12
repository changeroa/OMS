data "oci_identity_availability_domains" "ads" {
  compartment_id = var.tenancy_ocid
}

data "oci_core_images" "ubuntu_arm" {
  compartment_id           = var.compartment_ocid
  operating_system         = "Canonical Ubuntu"
  operating_system_version = "24.04"
  shape                    = "VM.Standard.A1.Flex"
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}

# 지출 알림: 설정된 예산 대비 1% 경보를 신청합니다. 즉시 통지나 과금 차단을 보장하지 않습니다.
resource "oci_budget_budget" "guard" {
  compartment_id = var.tenancy_ocid
  amount         = var.budget_amount
  reset_period   = "MONTHLY"
  target_type    = "COMPARTMENT"
  targets        = [var.tenancy_ocid]
  display_name   = "oms-free-tier-guard"
}

resource "oci_budget_alert_rule" "actual" {
  budget_id      = oci_budget_budget.guard.id
  threshold      = 1
  threshold_type = "PERCENTAGE"
  type           = "ACTUAL"
  recipients     = var.budget_alert_email
  message        = "OCI 지출이 발생했습니다. Always Free 한도를 넘었는지 확인하세요."
}

resource "oci_core_vcn" "this" {
  compartment_id = var.compartment_ocid
  cidr_blocks    = ["10.0.0.0/16"]
  display_name   = "oms-vcn"
  dns_label      = "oms"
  depends_on     = [oci_budget_alert_rule.actual]
}

resource "oci_core_internet_gateway" "this" {
  count          = var.enable_public_ipv4 ? 1 : 0
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.this.id
  display_name   = "oms-igw"
}

resource "oci_core_route_table" "this" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.this.id
  dynamic "route_rules" {
    for_each = var.enable_public_ipv4 ? [1] : []
    content {
      destination       = "0.0.0.0/0"
      destination_type  = "CIDR_BLOCK"
      network_entity_id = oci_core_internet_gateway.this[0].id
    }
  }
}

resource "oci_core_security_list" "this" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.this.id
  egress_security_rules {
    destination = "0.0.0.0/0"
    protocol    = "all"
  }
  dynamic "ingress_security_rules" {
    for_each = var.ssh_cidr == null ? [] : [var.ssh_cidr]
    content {
      source   = ingress_security_rules.value
      protocol = "6"
      tcp_options {
        min = 22
        max = 22
      }
    }
  }
}

resource "oci_core_subnet" "this" {
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.this.id
  cidr_block                 = "10.0.1.0/24"
  route_table_id             = oci_core_route_table.this.id
  security_list_ids          = [oci_core_security_list.this.id]
  dns_label                  = "pub"
  prohibit_public_ip_on_vnic = !var.enable_public_ipv4
}

resource "oci_core_instance" "vm" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
  compartment_id      = var.compartment_ocid
  display_name        = "oms-a1"
  shape               = "VM.Standard.A1.Flex"

  shape_config {
    ocpus         = var.ocpus
    memory_in_gbs = var.memory_gb
  }

  source_details {
    source_type             = "image"
    source_id               = data.oci_core_images.ubuntu_arm.images[0].id
    boot_volume_size_in_gbs = var.boot_volume_gb
  }

  create_vnic_details {
    subnet_id        = oci_core_subnet.this.id
    assign_public_ip = var.enable_public_ipv4
  }

  lifecycle {
    precondition {
      condition     = !var.enable_public_ipv4 || var.ssh_cidr != null
      error_message = "공인 IPv4를 활성화할 때 SSH용 IPv4 /32를 지정하세요."
    }
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
  }
}

moved {
  from = oci_core_internet_gateway.this
  to   = oci_core_internet_gateway.this[0]
}
