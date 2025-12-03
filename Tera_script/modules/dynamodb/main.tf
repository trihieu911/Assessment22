variable "env" {
  type = string
}

variable "table_name" {
  type = string
}

variable "billing_mode" {
  type    = string
  default = "PAY_PER_REQUEST"
}

variable "hash_key" {
  type    = string
  default = "id"
}

resource "aws_dynamodb_table" "this" {
  name         = "${var.env}-${var.table_name}"
  billing_mode = var.billing_mode
  hash_key     = var.hash_key

  attribute {
    name = var.hash_key
    type = "S"
  }
}

output "table_name" {
  value = aws_dynamodb_table.this.name
}


