variable "region" {
  type    = string
  default = "eu-north-1"
}

variable "client_cidr" {
  type = string
}

variable "secret_name" {
  type    = string
  default = "lab2/orders/db"
}
