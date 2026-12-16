variable "aadb2c_directories" {
  description = <<EOT
Map of aadb2c_directories, attributes below
Required:
    - data_residency_location
    - domain_name
    - resource_group_name
    - sku_name
Optional:
    - country_code
    - display_name
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_residency_location = string
    domain_name             = string
    resource_group_name     = string
    sku_name                = string
    country_code            = optional(string)
    display_name            = optional(string)
    tags                    = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        length(v.domain_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        v.country_code == null || (length(v.country_code) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        contains(["Asia Pacific", "Australia", "Europe", "Global", "United States"], v.data_residency_location)
      )
    ])
    error_message = "must be one of: \"Asia Pacific\", \"Australia\", \"Europe\", \"Global\", \"United States\""
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        contains(["PremiumP1", "PremiumP2"], v.sku_name)
      )
    ])
    error_message = "must be one of: \"PremiumP1\", \"PremiumP2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.aadb2c_directories : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

