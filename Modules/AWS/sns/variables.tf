variable "project_name" {
  description = "Project name used as prefix"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "email_subscription" {
  description = "Email address to subscribe to SNS topic"
  type        = string
  default     = "iphonejeevas1223@gmail.com"
}