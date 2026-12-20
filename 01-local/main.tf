variable "environment" {
  type    = string
  default = "prod"
}

resource "terraform_data" "app" {
  input = "python-api-${var.environment}"
}

output "app_name" {
  value = terraform_data.app.output
}
