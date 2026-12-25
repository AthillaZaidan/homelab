output "zone_id" {
  description = "Cloudflare Zone ID looked up by Terraform."
  value       = data.cloudflare_zone.primary.id
}

output "custom_waf_ruleset_id" {
  description = "ID of the managed custom WAF ruleset."
  value       = cloudflare_ruleset.custom_waf.id
}

output "api_rate_limit_ruleset_id" {
  description = "ID of the managed API rate limiting ruleset."
  value       = cloudflare_ruleset.api_rate_limit.id
}
