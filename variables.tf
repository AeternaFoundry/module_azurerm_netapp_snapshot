variable "netapp_snapshots" {
  description = <<EOT
Map of netapp_snapshots, attributes below
Required:
    - account_name
    - location
    - name
    - pool_name
    - resource_group_name
    - volume_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    account_name        = string
    location            = string
    name                = string
    pool_name           = string
    resource_group_name = string
    volume_name         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        can(regex("^[\\da-zA-Z][-_\\da-zA-Z]{3,63}$", v.name))
      )
    ])
    error_message = "must be between 4 and 64 characters in length and start with letters or numbers and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        can(regex("^[-_\\da-zA-Z]{3,64}$", v.account_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        can(regex("^[\\da-zA-Z][-_\\da-zA-Z]{2,63}$", v.pool_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and start with letters or numbers and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_snapshots : (
        can(regex("^[a-zA-Z][-_\\da-zA-Z]{0,63}$", v.volume_name))
      )
    ])
    error_message = "must be between 1 and 64 characters in length and start with letters and contains only letters, numbers, underscore or hyphens"
  }
}

