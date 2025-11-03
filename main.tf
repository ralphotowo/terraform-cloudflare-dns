resource "cloudflare_dns_record" "cf_dns_record" {
  provider = cloudflare

  for_each = {
    for zone_id, records in var.dns_records :
    zone_id => flatten([
      for r in records : merge(r, { zone_id = zone_id })
    ])
  }

  zone_id  = each.value.zone_id
  name     = each.value.name
  type     = each.value.type
  content  = each.value.content
  ttl      = each.value.ttl
  proxied  = each.value.proxied
  priority = each.value.priority
  tags     = each.value.tags
  comment  = each.value.comment
  data     = each.value.data
}
