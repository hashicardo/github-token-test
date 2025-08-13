terraform {
  required_providers {
    acme = {
      source  = "vancluever/acme"
      version = "~> 2.23"
    }
  }
}

provider "acme" {
  server_url = "https://acme-v02.api.letsencrypt.org/directory"
}

module "tls_certs" {
  source = "github.com/hashicardo/terraform-acme-tls-aws"

  route53_public_zone_name = var.route53_public_zone_name
  tls_cert_fqdn            = var.tls_cert_fqdn
  tls_cert_email_address   = var.tls_cert_email_address
  create_cert_files        = var.create_cert_files
  add_cert_filename_prefix = var.add_cert_filename_prefix
}