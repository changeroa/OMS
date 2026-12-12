provider "aws" { region = var.region }
resource "aws_dynamodb_table" "starter" {
  name           = var.name
  table_class    = "STANDARD"
  billing_mode   = "PROVISIONED"
  read_capacity  = 1
  write_capacity = 1
  hash_key       = "id"
  attribute {
    name = "id"
    type = "S"
  }
}
output "table_name" { value = aws_dynamodb_table.starter.name }
