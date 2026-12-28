output "access_key_id" {
  value     = aws_iam_access_key.eso.id
  sensitive = true
}

output "secret_access_key" {
  value     = aws_iam_access_key.eso.secret
  sensitive = true
}

output "db_address" {
  value = aws_db_instance.orders.address
}
