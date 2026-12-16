variable "virtual_machine_gallery_application_assignments" {
  description = <<EOT
Map of virtual_machine_gallery_application_assignments, attributes below
Required:
    - gallery_application_version_id
    - virtual_machine_id
Optional:
    - configuration_blob_uri
    - order
    - tag
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    gallery_application_version_id = string
    virtual_machine_id             = string
    configuration_blob_uri         = optional(string)
    order                          = optional(number)
    tag                            = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_gallery_application_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.gallery_application_version_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_gallery_application_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.virtual_machine_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_gallery_application_assignments : (
        v.order == null || (v.order >= 0 && v.order <= 2147483647)
      )
    ])
    error_message = "must be between 0 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_machine_gallery_application_assignments : (
        v.tag == null || (length(v.tag) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

