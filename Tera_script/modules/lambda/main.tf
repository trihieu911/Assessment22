variable "env" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnets" {
  type = list(string)
}

variable "kms_key_arn" {
  type = string
}

variable "filename" {
  type = string
}

variable "function_name" {
  type    = string
  default = null
}

resource "aws_iam_role" "lambda_exec" {
  name = "${var.env}-lambda-exec"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = { Service = "lambda.amazonaws.com" },
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_lambda_function" "this" {
  function_name = coalesce(var.function_name, "${var.env}-nodejs-fn")
  role          = aws_iam_role.lambda_exec.arn
  handler       = "index.handler"
  runtime       = "nodejs20.x"

  filename         = var.filename
  source_code_hash = filebase64sha256(var.filename)

  kms_key_arn = var.kms_key_arn

  vpc_config {
    subnet_ids         = var.private_subnets
    security_group_ids = []
  }

  environment {
    variables = {
      ENV = var.env
    }
  }
}

output "lambda_arn" {
  value = aws_lambda_function.this.arn
}

output "lambda_invoke_arn" {
  value = aws_lambda_function.this.invoke_arn
}


