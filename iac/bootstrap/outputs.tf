output "bucket_name" {
  description = "Bucket name: "
  value       = aws_s3_bucket.tfstate.bucket
}

output "bucket_region" {
  description = "Bucket region: "
  value       = aws_s3_bucket.tfstate.region
}