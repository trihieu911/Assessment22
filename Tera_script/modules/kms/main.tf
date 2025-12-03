variable "env" {
  type = string
}

resource "aws_kms_key" "cmk" {
  description         = "CMK for ${var.env}"
  enable_key_rotation = true

  tags = {
    Name = "${var.env}-cmk"
    Env  = var.env
  }
}

output "kms_key_arn" {
  value = aws_kms_key.cmk.arn
}


