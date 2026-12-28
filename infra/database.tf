resource "random_password" "db" {
  length  = 24
  special = false
}

resource "aws_kms_key" "orders" {
  description             = "lab2 orders"
  deletion_window_in_days = 7
}

resource "aws_kms_alias" "orders" {
  name          = "alias/lab2-orders"
  target_key_id = aws_kms_key.orders.key_id
}

resource "aws_security_group" "db" {
  name   = "lab2-orders-db"
  vpc_id = data.aws_vpc.default.id
}

resource "aws_vpc_security_group_ingress_rule" "db" {
  security_group_id = aws_security_group.db.id
  cidr_ipv4         = var.client_cidr
  ip_protocol       = "tcp"
  from_port         = 5432
  to_port           = 5432
}

resource "aws_db_instance" "orders" {
  identifier              = "lab2-orders"
  engine                  = "postgres"
  engine_version          = "16"
  instance_class          = "db.t4g.micro"
  allocated_storage       = 20
  storage_type            = "gp3"
  storage_encrypted       = true
  kms_key_id              = aws_kms_key.orders.arn
  db_name                 = "orders"
  username                = "orders_admin"
  password                = random_password.db.result
  publicly_accessible     = true
  backup_retention_period = 0
  skip_final_snapshot     = true
  apply_immediately       = true
}
