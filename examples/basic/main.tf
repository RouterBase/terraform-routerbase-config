variable "routerbase_api_key" {
  description = "RouterBase API key."
  type        = string
  default     = ""
  sensitive   = true
}

module "routerbase" {
  source = "../.."

  api_key = var.routerbase_api_key
  model   = "google/gemini-2.5-flash"
}

output "base_url" {
  value = module.routerbase.base_url
}

output "dotenv" {
  value     = module.routerbase.dotenv
  sensitive = true
}
