variable "api_key" {
  description = "RouterBase API key. Leave empty if you only need non-secret configuration outputs."
  type        = string
  default     = ""
  sensitive   = true
}

variable "base_url" {
  description = "OpenAI-compatible RouterBase base URL."
  type        = string
  default     = "https://routerbase.com/v1"
}

variable "model" {
  description = "Default RouterBase model identifier."
  type        = string
  default     = "google/gemini-2.5-flash"
}

variable "export_openai_compatible_names" {
  description = "When true, include OPENAI_BASE_URL and OPENAI_API_KEY aliases."
  type        = bool
  default     = true
}
