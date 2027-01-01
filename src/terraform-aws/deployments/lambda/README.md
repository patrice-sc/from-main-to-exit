# Lambda deployment root

Add the Lambda function resources in this directory. Keep this Terraform root and its state separate from the ECS Express Mode root so that selecting a runtime does not make Terraform replace resources from the other runtime.

Pass `../../common.tfvars` and the selected `../../environments/<environment>.tfvars` file to Terraform. Use the ECR repository output and an immutable image digest as deployment inputs. The container must also implement the Lambda runtime API.

This directory is a layout boundary only; the Lambda resources are not implemented yet.
