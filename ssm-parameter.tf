resource "aws_ssm_parameter" "app_url" {
  name  = "/${var.environment}/app_url"
  type  = "String"
  value = var.app_url
}
