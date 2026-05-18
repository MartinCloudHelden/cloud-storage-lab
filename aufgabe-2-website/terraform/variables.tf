# variables.tf

variable "aws_region" {
  description = "AWS-Region"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Eindeutiger Name des S3-Buckets (weltweit unique!)"
  type        = string
}
