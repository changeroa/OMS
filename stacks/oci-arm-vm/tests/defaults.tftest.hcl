mock_provider "oci" {
  mock_data "oci_identity_availability_domains" {
    defaults = { availability_domains = [{ name = "test-ad" }] }
  }
  mock_data "oci_core_images" {
    defaults = { images = [{ id = "test-image" }] }
  }
}

variables {
  region                = "ap-seoul-1"
  tenancy_ocid          = "test-tenancy"
  compartment_ocid      = "test-compartment"
  ssh_public_key        = "test-public-key"
  budget_alert_email    = "test@example.invalid"
  account_plan_verified = true
}

run "safe_defaults" {
  command = plan
  assert {
    condition     = length(oci_core_internet_gateway.this) == 0 && length(oci_core_security_list.this.ingress_security_rules) == 0 && oci_core_subnet.this.prohibit_public_ip_on_vnic
    error_message = "The default plan must not expose a public endpoint."
  }
}

run "guard_rejects_invalid_input" {
  command = plan
  variables {
    enable_public_ipv4 = true
  }
  expect_failures = [oci_core_instance.vm]
}
