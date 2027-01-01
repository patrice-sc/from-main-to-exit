# AWS Terraform layout: ECR

This example uses the maintained [terraform-aws-modules/ecr/aws](https://github.com/terraform-aws-modules/terraform-aws-ecr) module to create one private Amazon ECR repository for the selected environment. The same Terraform configuration is reused with `dev`, `uat`, or `prd` input values. The module version is pinned to `3.2.1`.

The repository name includes the environment, such as `hello-world-dev`. It has immutable image tags, encryption at rest, and image scanning when an image is pushed. Terraform does not build or push the application image.

The [parent README](../README.md) explains how the ECR root is separated from future ECS Express Mode and Lambda deployment roots.

## Prerequisites

- Terraform 1.5.7 or later.
- AWS provider 6.28 or later, below 7.0.
- AWS credentials configured outside Terraform files, using the AWS provider's normal credential chain.
- Permission to create and read ECR repositories in the selected AWS account and Region.

Do not put AWS credentials in a `.tfvars` file. `common.tfvars` contains project values that do not change by environment; the files in `../environments/` contain non-secret environment values.

## Create a repository

Run these commands from the repository root. `common.tfvars` supplies the invariant project name. The selected environment file supplies its environment and Region. Create a separate Terraform workspace for each environment so each repository has a separate state:

```text
terraform -chdir=src/terraform-aws/ecr init
terraform -chdir=src/terraform-aws/ecr workspace new dev
terraform -chdir=src/terraform-aws/ecr plan -var-file=../common.tfvars -var-file=../environments/dev.tfvars
```

Review the plan. It should show one ECR repository to add, named `hello-world-dev`. Create it only when you are ready to make an AWS resource:

```text
terraform -chdir=src/terraform-aws/ecr apply -var-file=../common.tfvars -var-file=../environments/dev.tfvars
```

Repeat with the `uat` or `prd` workspace and its matching variable file to create that environment's repository. The Azure DevOps pipeline can use an allow-listed `DEPLOY_ENV` value to select the environment file path. `DEPLOY_ENV` selects a file; it is not itself a Terraform variable.

The repository URL is available in the `repository_url` output. Use it to tag and push the already-built container image with Docker and the AWS CLI. Keep image build and push in the pipeline; keep ECR resource management in Terraform.

This example uses Terraform's local workspace state for learning. Do not use local state for a shared pipeline or production. Configure a protected remote backend with locking and a separate state per environment before team use. The repository refuses to delete itself while it contains images because `force_delete` is disabled.

The current Azure Pipelines definition does not yet format or validate this configuration. It does not authenticate to AWS, create repositories, or run `terraform apply`.
