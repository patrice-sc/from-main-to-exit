module "ecr" {
  source  = "terraform-aws-modules/ecr/aws"
  version = "3.2.1"

  repository_name                     = "${var.project_name}-${var.environment}"
  repository_image_tag_mutability     = "IMMUTABLE"
  repository_force_delete             = false
  repository_image_scan_on_push       = true
  repository_encryption_type          = "AES256"

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
