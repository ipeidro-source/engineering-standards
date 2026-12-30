provider "aws" {
  region              = var.aws_region
  allowed_account_ids = [var.aws_account_id]

  # Each resource adds its own Component tag.
  default_tags {
    tags = {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
