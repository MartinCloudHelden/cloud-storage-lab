# outputs.tf
# Was Terraform am Ende ausgibt, damit ihr es weiterverwenden könnt.

output "bucket_name" {
  description = "Name des angelegten Buckets"
  value       = aws_s3_bucket.lab.id
}

output "bucket_arn" {
  description = "ARN des Buckets — wird spaeter fuer IAM-Policies gebraucht"
  value       = aws_s3_bucket.lab.arn
}

output "region" {
  description = "Region, in der der Bucket liegt"
  value       = var.aws_region
}
