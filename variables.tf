variable "web_pubsub_private_link_resource_lookup" {
  description = <<EOT
Map of web_pubsub_private_link_resource_lookup, attributes below
Required:
    - web_pubsub_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    web_pubsub_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_private_link_resource_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.web_pubsub_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

