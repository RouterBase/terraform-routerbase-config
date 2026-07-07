output "base_url" {
  description = "RouterBase OpenAI-compatible base URL."
  value       = var.base_url
}

output "model" {
  description = "Default RouterBase model identifier."
  value       = var.model
}

output "environment" {
  description = "Environment variables for RouterBase and OpenAI-compatible SDKs."
  value       = local.environment
  sensitive   = true
}

output "dotenv" {
  description = "A dotenv-style configuration snippet for RouterBase."
  value = join("\n", [
    for key, value in local.environment : "${key}=${value}"
  ])
  sensitive = true
}
