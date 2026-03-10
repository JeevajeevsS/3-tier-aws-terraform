# ============================================================
# LAMBDA MODULE - main.tf
# Lambda Function with S3 trigger
# ============================================================

# ----------------------------
# Lambda Function Code (inline)
# ----------------------------
data "archive_file" "lambda_zip" {
  type        = "zip"
  output_path = "${path.module}/lambda_function.zip"

  source {
    content  = <<-EOF
      import json
      import boto3
      import os

      def handler(event, context):
          print("Event received:", json.dumps(event))
          return {
              "statusCode": 200,
              "body": json.dumps({
                  "message": "Hello from ${var.project_name} Lambda!",
                  "environment": os.environ.get("ENVIRONMENT", "dev")
              })
          }
    EOF
    filename = "index.py"
  }
}

# ----------------------------
# Lambda Function
# ----------------------------
resource "aws_lambda_function" "main" {
  function_name    = "${var.project_name}-lambda"
  role             = var.lambda_role_arn
  runtime          = var.runtime
  handler          = var.handler
  memory_size      = var.memory_size
  timeout          = var.timeout
  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  environment {
    variables = {
      ENVIRONMENT     = var.environment
      S3_BUCKET_NAME  = var.s3_bucket_name
      PROJECT_NAME    = var.project_name
    }
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-lambda"
  })
}

# ----------------------------
# CloudWatch Log Group for Lambda
# ----------------------------
resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${aws_lambda_function.main.function_name}"
  retention_in_days = 14

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-lambda-logs"
  })
}

# ----------------------------
# S3 Trigger for Lambda
# ----------------------------
resource "aws_s3_bucket_notification" "lambda_trigger" {
  bucket = var.s3_bucket_name

  lambda_function {
    lambda_function_arn = aws_lambda_function.main.arn
    events              = ["s3:ObjectCreated:*"]
  }

  depends_on = [aws_lambda_permission.s3_invoke]
}

# ----------------------------
# Permission for S3 to invoke Lambda
# ----------------------------
resource "aws_lambda_permission" "s3_invoke" {
  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.main.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = "arn:aws:s3:::${var.s3_bucket_name}"
}