variable "policies" {
  description = "A map of Security Hub configuration policies and their target scopes."
  type = map(object({
    target_id        = string
    enabled_controls = list(string)
  }))
}