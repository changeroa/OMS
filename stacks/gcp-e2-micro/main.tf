resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "budgets" {
  service            = "billingbudgets.googleapis.com"
  disable_on_destroy = false
}

data "google_project" "this" {}

# 과금 가드: 이 프로젝트에서 지출이 생기면 결제 계정 관리자에게 메일이 갑니다.
resource "google_billing_budget" "guard" {
  billing_account = var.billing_account_id
  display_name    = "oms-free-tier-guard"

  budget_filter {
    projects = ["projects/${data.google_project.this.number}"]
  }

  amount {
    specified_amount {
      currency_code = var.budget_currency
      units         = tostring(var.budget_amount)
    }
  }

  threshold_rules {
    threshold_percent = 0.01
  }

  threshold_rules {
    threshold_percent = 1.0
  }

  depends_on = [google_project_service.budgets]
}

resource "google_compute_instance" "vm" {
  name         = "oms-e2-micro"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = var.disk_gb
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"
    dynamic "access_config" {
      for_each = var.assign_public_ip ? [1] : []
      content {}
    }
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }

  depends_on = [google_project_service.compute, google_billing_budget.guard]
}
