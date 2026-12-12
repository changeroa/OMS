# Free 플랜, Workers 및 D1 할당량을 계정에서 확인하세요. 이 설정은 사용량 전체를 제한하지 않습니다.
resource "cloudflare_d1_database" "db" {
  account_id = var.account_id
  name       = "${var.name}-db"
}

resource "cloudflare_workers_script" "app" {
  account_id  = var.account_id
  script_name = "${var.name}-app"
  main_module = "worker.mjs"
  content     = file("${path.module}/worker.mjs")

  bindings = [{
    name = "DB"
    type = "d1"
    id   = cloudflare_d1_database.db.id
  }]
}

resource "cloudflare_workers_script_subdomain" "app" {
  account_id       = var.account_id
  script_name      = cloudflare_workers_script.app.script_name
  enabled          = var.enable_public_worker
  previews_enabled = false
}
