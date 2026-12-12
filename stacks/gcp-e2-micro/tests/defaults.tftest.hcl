mock_provider "google" {
  mock_data "google_project" {
    defaults = { billing_account = "AAAAAA-BBBBBB-CCCCCC", number = "123456789012" }
  }
}

variables {
  project_id            = "oms-test-project"
  billing_account_id    = "AAAAAA-BBBBBB-CCCCCC"
  subnetwork            = "projects/oms-test-project/regions/us-central1/subnetworks/test"
  account_plan_verified = true
}

run "safe_defaults" {
  command = plan
  assert {
    condition     = length(google_compute_instance.vm.network_interface[0].access_config) == 0
    error_message = "The default plan must not expose a public endpoint."
  }
}

run "guard_rejects_invalid_input" {
  command = plan
  variables {
    zone = "us-east1-b"
  }
  expect_failures = [google_compute_instance.vm]
}
