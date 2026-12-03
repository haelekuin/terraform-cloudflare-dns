variable "zone_id" {
  description = "Cloudflare zone ID"
  type        = string
}

variable "tags" {
  description = "Default tags"
  type        = list(string)
  default     = []
}

variable "records" {
  description = "DNS records"
  default     = {}
  type = map(object({
    zone_id  = optional(string)
    name     = string
    type     = string
    content  = string
    ttl      = optional(number)
    proxied  = optional(bool, false)
    priority = optional(number)
    comment  = optional(string)
    tags     = optional(list(string), [])
  }))

  validation {
    condition = alltrue([
      for r in var.records :
      !r.proxied || coalesce(r.ttl, 1) == 1
    ])
    error_message = "If proxied is true, ttl must be 1 or unset."
  }
}
