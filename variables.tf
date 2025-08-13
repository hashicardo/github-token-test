#------------------------------------------------------------------------------
# Provider
#------------------------------------------------------------------------------
variable "aws_region" {
  type        = string
  description = "AWS region to use."
  default     = null
}

#------------------------------------------------------------------------------
# Module inputs
#------------------------------------------------------------------------------
variable "route53_public_zone_name" {
  type        = string
  description = "Name of public Route53 hosted zone to use for DNS validation during TLS certificate creation."
}

variable "tls_cert_fqdn" {
  type        = string
  description = "Fully-qualified domain name (FQDN) of TLS certificate. This will be set as the Common Name of the certificate."

  validation {
    condition     = endswith(var.tls_cert_fqdn, ".${var.route53_public_zone_name}")
    error_message = "Value after the hostname portion must end with '.${var.route53_public_zone_name}' (the hosted zone specified in `route53_public_zone_name`)."
  }
}

variable "tls_cert_email_address" {
  type        = string
  description = "Email address used for TLS certificate registration and recovery contact."
}

variable "tls_cert_pre_check_delay" {
  type        = number
  description = "Number of seconds to wait before checking for DNS propagation during TLS certificate creation."
  default     = 20
}

variable "create_cert_files" {
  type        = bool
  description = "Boolean to create TLS certificate files (in PEM format) locally within your Terraform working directory."
  default     = false
}

variable "add_cert_filename_prefix" {
  type        = bool
  description = "Boolean to add a filename prefix of `tls_cert_fqdn` to the TLS certificate files. Only valid when `create_cert_files` is `true`."
  default     = true
}