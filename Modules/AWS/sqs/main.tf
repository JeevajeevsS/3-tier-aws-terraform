# ============================================================
# SQS MODULE - main.tf
# Simple Queue Service with Dead Letter Queue
# ============================================================

# ----------------------------
# Dead Letter Queue (DLQ)
# ----------------------------
resource "aws_sqs_queue" "dlq" {
  name                      = "${var.project_name}-dlq"
  message_retention_seconds = 1209600 # 14 days

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-dlq"
  })
}

# ----------------------------
# Main SQS Queue
# ----------------------------
resource "aws_sqs_queue" "main" {
  name                       = "${var.project_name}-queue"
  message_retention_seconds  = var.message_retention_seconds
  visibility_timeout_seconds = var.visibility_timeout_seconds

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq.arn
    maxReceiveCount     = 3
  })

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-queue"
  })
}

# ----------------------------
# SQS Queue Policy
# ----------------------------
resource "aws_sqs_queue_policy" "main" {
  queue_url = aws_sqs_queue.main.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = { Service = "sns.amazonaws.com" }
        Action    = "sqs:SendMessage"
        Resource  = aws_sqs_queue.main.arn
        Condition = {
          ArnEquals = {
            "aws:SourceArn" = var.sns_topic_arn
          }
        }
      }
    ]
  })
}

# ----------------------------
# SNS to SQS Subscription
# ----------------------------
resource "aws_sns_topic_subscription" "sqs" {
  topic_arn = var.sns_topic_arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.main.arn
}