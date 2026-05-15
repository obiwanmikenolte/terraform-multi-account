variable "app_url" {
  type        = string
  description = "The application's URL"
}

variable "aws_assume_role" {
  type        = string
  description = "The AWS role to assume when managing the environment"
}

variable "aws_region" {
  type        = string
  description = "The AWS region used by the environment"
}

variable "environment" {
  type        = string
  description = "The application's environment"
}
