variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "rp"
}

variable "domain_name" {
  description = "Root domain, example: gamela.shop"
  type        = string
}

variable "frontend_domain" {
  description = "Frontend DNS name, example: resume.gamela.shop"
  type        = string
}

variable "api_domain" {
  description = "API DNS name, example: api.gamela.shop"
  type        = string
}

variable "sender_email" {
  description = "SES sender email (must be verified if SES is sandboxed)"
  type        = string
}

variable "db_username" {
  type    = string
  default = "portaladmin"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 4
}
variable "frontend_bucket" {
  description = "S3 bucket name for frontend"
  default     = "rp-frontend.gamela.shop"
}

variable "resumes_bucket" {
  description = "S3 bucket name for resumes"
  default     = "rp-resumes.gamela.shop"
}