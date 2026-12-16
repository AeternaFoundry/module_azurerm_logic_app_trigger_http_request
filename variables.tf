variable "logic_app_trigger_http_requests" {
  description = <<EOT
Map of logic_app_trigger_http_requests, attributes below
Required:
    - logic_app_id
    - name
    - schema
Optional:
    - method
    - relative_path
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    logic_app_id  = string
    name          = string
    schema        = string
    method        = optional(string)
    relative_path = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_trigger_http_requests : (
        can(regex("^(/[^/]+/[^/]+)+$", v.logic_app_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_trigger_http_requests : (
        can(jsondecode(v.schema))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_trigger_http_requests : (
        v.relative_path == null || (can(regex("^[A-Za-z0-9_/}{]+$", v.relative_path)))
      )
    ])
    error_message = "can only contain alphanumeric characters, underscores, forward slashes and curly braces"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

