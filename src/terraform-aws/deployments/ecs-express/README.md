# ECS Express Mode deployment root

Add the ECS Express Mode application resources in this directory. Keep this Terraform root and its state separate from the Lambda root so that selecting a runtime does not make Terraform replace resources from the other runtime.

Pass `../../common.tfvars` and the selected `../../environments/<environment>.tfvars` file to Terraform. Use the ECR repository output and an immutable image digest as deployment inputs.

This directory is a layout boundary only; the ECS Express Mode resources are not implemented yet.
