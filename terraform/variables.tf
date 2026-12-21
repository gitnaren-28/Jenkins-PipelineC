variable "aws_region" {
  description = "AWS region in which to create the S3 bucket."
  type        = string
  default     = "us-east-1"
}

variable "bucket_prefix" {
  description = "Prefix for the globally unique S3 bucket name."
  type        = string
  default     = "jenkins-pipeline"

  validation {
    condition     = length(var.bucket_prefix) >= 3 && length(var.bucket_prefix) <= 47 && can(regex("^[a-z0-9][a-z0-9.-]*$", var.bucket_prefix))
    error_message = "bucket_prefix must be 3-47 lowercase letters, numbers, periods, or hyphens and must start with a letter or number."
  }
}
