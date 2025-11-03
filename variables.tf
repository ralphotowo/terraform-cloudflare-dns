variable "cloudflare_api_token" {
  description = "Cloudflare API token for authentication"
  type        = string
  default     = null
}

variable "dns_records" {
  description = "DNS records to create"
  type = map(list(object({
    name     = string
    type     = string
    content  = string
    ttl      = optional(number, 1)
    proxied  = optional(bool, false)
    priority = optional(number)
    tags     = optional(list(string), [])
    comment  = optional(string, "")
    # data = optional(list(object({
    #   flags   = number
    #   tag     = string
    #   content = string
    # })))
  })))
}
