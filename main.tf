resource "cloudflare_dns_record" "all" {
  for_each = {
    for k, v in var.records : k => {
      zone_id  = coalesce(v.zone_id, var.zone_id)
      name     = v.name
      type     = v.type
      content  = v.content
      proxied  = v.proxied
      ttl      = v.proxied ? 1 : coalesce(v.ttl, 3600)
      priority = v.priority
      comment  = v.comment
      tags     = distinct(concat(v.tags, var.tags))
    }
  }

  zone_id  = each.value.zone_id
  name     = each.value.name
  type     = each.value.type
  content  = each.value.content
  proxied  = each.value.proxied
  ttl      = each.value.ttl
  priority = each.value.priority
  comment  = each.value.comment
  tags     = each.value.tags
}
