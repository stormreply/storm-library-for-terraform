variable "backend_bucket" {
  description = "Central backend bucket of the Storm Library for Terraform (SLT)™"
  type        = string
}

variable "oidc_principal" {
  description = "Github owner (org or user) of repositories permitted to deploy to AWS"
  type        = string
}

variable "oidc_principal_id" {
  description = <<-EOD
    Numeric GitHub id of the owner (org or user) given in oidc_principal. Required for
    repositories that use GitHub's immutable OIDC subject claim format
    (repo:<owner>@<owner_id>/<repo>@<repo_id>). Empty: only the classic format is trusted.
  EOD
  type        = string
  default     = ""
}
