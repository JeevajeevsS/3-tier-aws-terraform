# ============================================================
# SNS MODULE - main.tf
# Simple Notification Service
# ============================================================

# ----------------------------
# SNS Topic
# ----------------------------
resource "aws_sns_topic" "main" {
  name = "${var.project_name}-sns-topic"

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-sns-topic"
  })
}

# ----------------------------
# SNS Topic Policy
# ----------------------------
resource "aws_sns_topic_policy" "main" {
  arn = aws_sns_topic.main.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = { AWS = "*" }
        Action    = "sns:Publish"
        Resource  = aws_sns_topic.main.arn
      }
    ]
  })
}

# ----------------------------
# Email Subscription
# ----------------------------
resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.main.arn
  protocol  = "email"
  endpoint  = var.email_subscription
}

# ----------------------------
# CloudWatch Alarm - High CPU
# ----------------------------
resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "${var.project_name}-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "Triggered when CPU exceeds 80%"
  alarm_actions       = [aws_sns_topic.main.arn]
  ok_actions          = [aws_sns_topic.main.arn]

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-high-cpu-alarm"
  })
}