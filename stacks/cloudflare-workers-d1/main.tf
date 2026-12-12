# Workers Free 플랜은 결제 수단 없이 일일 요청 한도에서 멈추고 과금하지 않습니다.
# Workers Paid로 올리지 않는 한 별도 예산 가드가 필요 없습니다(Cloudflare에는 예산 API가 없음).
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
  account_id  = var.account_id
  script_name = cloudflare_workers_script.app.script_name
  enabled     = true
}
