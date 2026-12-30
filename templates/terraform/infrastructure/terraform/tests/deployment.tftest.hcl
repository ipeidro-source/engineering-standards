mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = { names = ["a", "b"] }
  }
}
variables {
  project        = "my-app"
  aws_region     = "eu-south-2"
  aws_account_id = "000000000000"
  vpc_cidr       = "10.10.0.0/16"
}
run "names_include_the_environment" {
  command = plan
  variables { environment = "dev" }
  assert {
    condition     = aws_vpc.main.tags.Name == "my-app-dev-network"
    error_message = "Names must be <project>-<environment>-<component>."
  }
}
run "rejects_an_unknown_environment" {
  command = plan
  variables { environment = "staging" }
  expect_failures = [var.environment]
}
