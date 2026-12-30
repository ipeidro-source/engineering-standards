plugin "terraform" {
  enabled = true
  preset  = "all"
}

plugin "aws" {
  enabled = true
  version = "0.50.0"
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
}

# Tags of policies/deployment.md. It also reads the default_tags of the provider.
rule "aws_resource_missing_tags" {
  enabled = true
  tags    = ["Project", "Environment", "Component", "ManagedBy"]
}

# Resources are grouped in one file per component, not in main.tf.
rule "terraform_standard_module_structure" {
  enabled = false
}
