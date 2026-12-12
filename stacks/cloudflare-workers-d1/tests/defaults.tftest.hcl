mock_provider "cloudflare" {}

variables {
  account_id            = "0123456789abcdef0123456789abcdef"
  account_plan_verified = true
}

run "safe_defaults" {
  command = plan
  assert {
    condition     = !cloudflare_workers_script_subdomain.app.enabled && !cloudflare_workers_script_subdomain.app.previews_enabled
    error_message = "The default plan must not expose a public endpoint."
  }
}

run "guard_rejects_invalid_input" {
  command = plan
  variables {
    account_plan_verified = false
  }
  expect_failures = [var.account_plan_verified]
}
