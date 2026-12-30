variable "project" {
  description = "Project name: the repository name, or its fixed short form"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9]*(-[a-z0-9]+)*$", var.project)) && length(var.project) <= 20
    error_message = "Use lowercase kebab-case, with 20 characters at most."
  }
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "The environment must be dev, test or prod."
  }
}

variable "aws_region" {
  description = "AWS region of every resource"
  type        = string
}

variable "aws_account_id" {
  description = "Account where this environment lives; any other one is rejected"
  type        = string
  sensitive   = true
}

variable "vpc_cidr" {
  description = "IPv4 range of the VPC"
  type        = string
}
