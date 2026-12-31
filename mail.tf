# Domains that never send mail. The DMARC record tells receiving servers to
# reject anything that claims to come from them or from one of their subdomains.
# It does not affect mail sent *to* these domains.
resource "cloudflare_dns_record" "no_mail" {
  for_each = toset(var.no_mail_domains)

  zone_id = var.cloudflare_zone_id
  name    = "_dmarc.${each.value}"
  type    = "TXT"
  content = "\"v=DMARC1; p=reject; sp=reject; adkim=s; aspf=s\""
  ttl     = 1 # Automatic TTL
  comment = "Managed by Terraform"
}
