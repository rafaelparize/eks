variable "aws_region" {
  type = string
  description = "Bucket S3 region"
  default = "us-east-1"
}

variable "bucket_name" {
  type = string
  description = "Bucket name. Empty = eks-<your account ID>"
  default = ""
}