variable "project_name" {
  description = "Project name for tagging"
  type        = string
}

variable "instance_id" {
  description = "EC2 Instance ID to monitor"
  type        = string
}

variable "alarm_email" {
  description = "Email address to receive alarm notifications"
  type        = string
}
