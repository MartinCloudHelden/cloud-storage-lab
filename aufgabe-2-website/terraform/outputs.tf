# outputs.tf

output "bucket_name" {
  description = "Name des angelegten Buckets"
  value       = aws_s3_bucket.website.id
}

output "website_url" {
  description = "Eure Website — hier im Browser oeffnen"
  value       = "http://${aws_s3_bucket_website_configuration.website.website_endpoint}"
}

output "website_endpoint" {
  description = "Roher Endpoint ohne http:// — falls ihr ihn weiterverwenden wollt"
  value       = aws_s3_bucket_website_configuration.website.website_endpoint
}
