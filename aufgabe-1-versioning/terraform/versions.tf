# versions.tf
# Legt fest, mit welchen Terraform- und Provider-Versionen wir arbeiten.
# So weiß jeder im Team: gleiche Versionen → gleiche Ergebnisse.

terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Der AWS Provider — die "Brücke" zwischen Terraform und AWS.
# Die Region kommt aus variables.tf, damit man sie zentral ändern kann.
provider "aws" {
  region = var.aws_region
}
