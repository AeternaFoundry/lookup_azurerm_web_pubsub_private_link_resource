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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

