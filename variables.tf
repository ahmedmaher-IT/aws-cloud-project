variable "project_name" {
  description = "Project name used for tagging all resources"
  type        = string
  default     = "ahmed-cloud-project"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "S3 bucket name - must be globally unique"
  type        = string
  default     = "ahmed-cloud-project-bucket-2025"
}

variable "alarm_email" {
  description = "Email address to receive CloudWatch alarm notifications"
  type        = string
  default     = "ahmed.maher1862003@gmail.com"
}
