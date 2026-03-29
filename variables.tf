variable "account_id" {
  description = "The Cloudflare Account ID"
  type        = string
}

variable "account_name" {
  description = "Name of an account"
  type        = string
}

variable "account_members" {
  description = "List of account members"

  type = map(object({
    email  = string
    roles  = optional(list(string), ["5c35d2bf3a545e6b7560b826c0d23c39"]) # Default Minimal Access
    status = optional(string)
  }))

  default = {}
}