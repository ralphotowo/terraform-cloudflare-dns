output "provider" {
  description = "Cloudflare provider configuration output"
  value       = "Provider successfully configured"
}

output "record_ids" {
  description = "IDs of the created DNS records"
  value       = [for r in cloudflare_dns_record.cf_dns_record : r.id]
}
