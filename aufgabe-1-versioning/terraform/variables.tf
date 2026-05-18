# variables.tf
# Hier definieren wir, welche Werte von außen reinkommen.
# Die konkreten Werte stehen in terraform.tfvars (die ihr selbst anlegt).

variable "aws_region" {
  description = "AWS-Region, in der der Bucket angelegt wird"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Eindeutiger Name des S3-Buckets (weltweit unique!)"
  type        = string
  # Kein Default — den müsst ihr selbst setzen, damit es keine Kollisionen gibt.
}
