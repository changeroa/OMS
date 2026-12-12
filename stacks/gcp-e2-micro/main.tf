resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "budgets" {
  service            = "billingbudgets.googleapis.com"
  disable_on_destroy = false
}

data "google_project" "this" {}

# 지출 알림: 결제 계정의 알림 설정과 수신자를 확인하세요. 과금은 차단하지 않습니다.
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
    subnetwork = var.subnetwork
    dynamic "access_config" {
      for_each = var.assign_public_ip ? [1] : []
      content {}
    }
  }

  metadata = {
    enable-oslogin         = "TRUE"
    block-project-ssh-keys = "TRUE"
  }

  lifecycle {
    precondition {
      condition     = startswith(var.zone, "${var.region}-") && startswith(var.subnetwork, "projects/${var.project_id}/regions/${var.region}/subnetworks/") && data.google_project.this.billing_account == var.billing_account_id
      error_message = "프로젝트의 연결 결제 계정과 무료 리전 내 존·서브넷이 모두 일치해야 합니다."
    }
  }

  depends_on = [google_project_service.compute, google_billing_budget.guard]
}
