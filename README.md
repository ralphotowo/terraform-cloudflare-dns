# Cloudflare DNS Records 

This Terraform module provisions and manages DNS records in Cloudflare zones. 

## Prerequisites

Before using this Terraform module, ensure you have the following:
- Cloudflare Account & Zone IDs, see [documentation](https://developers.cloudflare.com/fundamentals/setup/find-account-and-zone-ids/).
- A Domain name managed with Cloudflare.
- A Cloudflare API token with zone permissions to manage records, set as value of environment variable `CLOUDFLARE_API_TOKEN`.

## Compatibility

This module is meant for use with Terraform 1.6+.

```hcl
module "cloudflare_dns" {
  source = "git@gitlab.com:enomy/terraform/terraform-cloudflare-dns.git"
  zone_id = var.cloudflare_zone_id
  dns_records = [
    {
      name = "shops"
      type = "CNAME"
      content = "api.enomy.cloud"
      ttl = 30
    }
  ]
}
```

## How it works

Perform the following commands on the project folder:

- `terraform init` to get the plugins
- `terraform plan` to see the infrastructure plan
- `terraform apply` to apply the infrastructure build
- `terraform destroy` to destroy the built infrastructure

## File structure

The project has the following folders and files:

- `main.tf` > Contains all resources and business logic to create them.
- `variables.tf` > Variables needed to provision de module.
- `version.tf` > Minimum required terraform version.

## References

- https://developers.cloudflare.com/terraform/
- https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs
