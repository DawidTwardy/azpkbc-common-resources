variable "project" {
  description = "Project name"
  type        = string
  nullable    = false
  default     = "azpkbc-tf-boilerplate"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  nullable    = false
  default     = "azpkbc-tf-boilerplate-test"
}

variable "location" {
  description = <<-EOT
  Azure region - konto EDU ma ograniczoną listę regionów do:
  - germanywestcentral
  - switzerlandnorth
  - francecentral
  - swedencentral
  - norwayeast
  Wobec tego niektórych zasobów np. Key Vault nie da się utworzyć poza tymi regionami
  EOT
  nullable    = false
  type        = string
  default     = "swedencentral"
}

variable "default_tags" {
  description = "Typowe tagi dla zasobów."
  nullable    = false
  type = object({
    environment = string
    project     = string
    lab         = string
    group       = string
    subgroup    = string
    owner       = string
  })
  default = {
    environment = "dev"
    project     = "prc-lab"
    lab         = "02"
    group       = "14Kx"
    subgroup    = "K0x"
    owner       = "Xavras Wyżryn"
  }
}
