resource "aws_secretsmanager_secret" "db" {
  name                    = var.secret_name
  kms_key_id              = aws_kms_key.orders.arn
  recovery_window_in_days = 0
}

resource "aws_secretsmanager_secret_version" "db" {
  secret_id = aws_secretsmanager_secret.db.id
  secret_string = jsonencode({
    username = aws_db_instance.orders.username
    password = random_password.db.result
    host     = aws_db_instance.orders.endpoint
    port     = aws_db_instance.orders.port
    dbname   = aws_db_instance.orders.db_name
  })
}
