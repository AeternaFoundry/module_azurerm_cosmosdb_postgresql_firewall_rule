variable "cosmosdb_postgresql_firewall_rules" {
  description = <<EOT
Map of cosmosdb_postgresql_firewall_rules, attributes below
Required:
    - cluster_id
    - end_ip_address
    - name
    - start_ip_address
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cluster_id       = string
    end_ip_address   = string
    name             = string
    start_ip_address = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_postgresql_firewall_rules : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]{0,}[a-zA-Z0-9_]$", v.name))
      )
    ])
    error_message = "must consist of letters, digits, underscores, periods and hyphens. The first character must be a letter or digit, and the last character must be a letter, a digit or an underscore"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_postgresql_firewall_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

