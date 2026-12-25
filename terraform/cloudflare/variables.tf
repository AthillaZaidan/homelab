variable "cloudflare_api_token" {
  description = "Scoped Cloudflare API token (Zone:Read + Zone WAF:Edit on the target zone). Pass via TF_VAR_cloudflare_api_token or terraform.tfvars (gitignored)."
  type        = string
  sensitive   = true
}

variable "zone_name" {
  description = "Cloudflare DNS zone name (e.g. athilla.tech)."
  type        = string
  default     = "athilla.tech"
}

variable "api_rate_limit_host" {
  description = "Hostname whose /api/* endpoints are protected by rate limiting."
  type        = string
  default     = "fishora.athilla.tech"
}

variable "api_rate_limit_requests_per_10s" {
  description = "Maximum requests per 10 seconds per IP per Cloudflare colo (Cloudflare Free plan requires period=10)."
  type        = number
  default     = 60
}
