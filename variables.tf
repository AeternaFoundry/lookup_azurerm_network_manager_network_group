variable "network_manager_network_group_lookup" {
  description = <<EOT
Map of network_manager_network_group_lookup, attributes below
Required:
    - name
    - network_manager_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name               = string
    network_manager_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_network_group_lookup : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_network_group_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.network_manager_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

