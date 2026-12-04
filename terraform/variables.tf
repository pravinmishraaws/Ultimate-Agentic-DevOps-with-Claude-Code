variable "region" {
  description = "AWS region for the S3 bucket and provider. CloudFront itself is global."
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name used in resource names and the Project tag."
  type        = string
  default     = "joaoportfolio-site"
}

variable "environment" {
  description = "Environment name used in the Environment tag."
  type        = string
  default     = "production"
}

variable "domain_name" {
  description = "Optional custom domain. Reserved for future use: wiring it up requires an ACM certificate in us-east-1 and CloudFront aliases/viewer_certificate changes. Leave empty for the default *.cloudfront.net domain."
  type        = string
  default     = ""
}
