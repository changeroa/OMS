output "worker_name" {
  description = "배포된 Worker 이름. URL은 https://<worker_name>.<계정 서브도메인>.workers.dev 입니다."
  value       = cloudflare_workers_script.app.script_name
}

output "d1_database_id" {
  description = "D1 데이터베이스 ID."
  value       = cloudflare_d1_database.db.id
}
