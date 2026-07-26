variable "name" {
  description = "ECS cluster name"
  type        = string
  nullable    = false
}

variable "container_insights" {
  description = "Argument to provide for configuring Container Insights"

  type    = string
  default = "enhanced"

  validation {
    condition     = contains(["disabled", "enabled", "enhanced"], var.container_insights)
    error_message = "container_insights must be one of 'disabled', 'enabled', or 'enhanced'"
  }
  nullable = false
}

// -- Misc -----------------------

variable "tags" {
  description = "Tags to apply to the ECS resources"

  type     = map(string)
  default  = {}
  nullable = false
}
