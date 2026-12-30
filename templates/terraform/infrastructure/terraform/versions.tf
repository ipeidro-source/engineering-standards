terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # The bucket, the region and the key are given in "terraform init -backend-config".
  backend "s3" {
    encrypt      = true
    use_lockfile = true
  }
}
