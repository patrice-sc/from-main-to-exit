variable "project_name" {
  description = "Lowercase name used as the prefix for the ECR repository."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]*$", var.project_name))
    error_message = "project_name must use lowercase letters, digits, or hyphens and start with a letter or digit."
  }
}

variable "environment" {
  description = "Deployment environment used in the repository name and tags."
  type        = string

  validation {
    condition     = contains(["dev", "uat", "prd"], var.environment)
    error_message = "environment must be dev, uat, or prd."
  }
}

variable "aws_region" {
  description = "AWS Region where Terraform creates the ECR repository."
  type        = string
}
