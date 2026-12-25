# Look up the existing zone dynamically (read-only; does not manage or modify DNS/Tunnel).
data "cloudflare_zone" "primary" {
  name = var.zone_name
}

# Custom WAF rule: block common secret-file & CMS scanner probes at Cloudflare Edge
# before they ever reach the Cloudflare Tunnel or the LOQ host.
resource "cloudflare_ruleset" "custom_waf" {
  zone_id     = data.cloudflare_zone.primary.id
  name        = "homelab-custom-waf"
  description = "Block common scanner and secret-probe paths at the edge"
  kind        = "zone"
  phase       = "http_request_firewall_custom"

  rules {
    action      = "block"
    description = "Block common secret and CMS scanner paths"
    expression  = "(http.request.uri.path contains \"/.env\" or http.request.uri.path contains \"/.git\" or starts_with(http.request.uri.path, \"/wp-admin\") or http.request.uri.path eq \"/wp-login.php\" or http.request.uri.path eq \"/xmlrpc.php\")"
    enabled     = true
  }
}

# Rate limiting rule for Fishora API endpoints (Cloudflare Free plan: 1 rule,
# period=10s, mitigation_timeout=10s, characteristics includes cf.colo.id).
resource "cloudflare_ruleset" "api_rate_limit" {
  zone_id     = data.cloudflare_zone.primary.id
  name        = "homelab-api-rate-limit"
  description = "Protect homelab API endpoints from abusive bursts at Cloudflare Edge"
  kind        = "zone"
  phase       = "http_ratelimit"

  rules {
    action      = "block"
    description = "Rate limit Fishora /api/* per IP per colo"
    expression  = "(http.host eq \"${var.api_rate_limit_host}\" and starts_with(http.request.uri.path, \"/api/\"))"
    enabled     = true

    ratelimit {
      characteristics     = ["ip.src", "cf.colo.id"]
      period              = 10
      requests_per_period = var.api_rate_limit_requests_per_10s
      mitigation_timeout  = 10
    }
  }
}
