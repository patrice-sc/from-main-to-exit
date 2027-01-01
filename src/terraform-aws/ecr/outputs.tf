output "repository_name" {
  description = "Name of the ECR repository."
  value       = module.ecr.repository_name
}

output "repository_url" {
  description = "Registry URL to use when tagging and pushing an image."
  value       = module.ecr.repository_url
}

output "repository_arn" {
  description = "Amazon Resource Name of the ECR repository."
  value       = module.ecr.repository_arn
}
