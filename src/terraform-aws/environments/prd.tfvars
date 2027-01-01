environment  = "prd"
aws_region   = "eu-west-1"
*** Add File: C:\Users\patri\OneDrive\repos\from-main-to-exit\src\terraform-aws\common.tfvars
project_name = "hello-world"
*** Add File: C:\Users\patri\OneDrive\repos\from-main-to-exit\src\terraform-aws\README.md
# AWS Terraform stacks

This folder separates the shared image registry from the application runtime. Choose a runtime root for an application deployment; keep its state separate from the registry.

```text
terraform-aws/
  common.tfvars
  environments/
    dev.tfvars
    uat.tfvars
    prd.tfvars
  ecr/
    main.tf
    variables.tf
    outputs.tf
  deployments/
    ecs-express/
    lambda/
```

`common.tfvars` holds invariant values such as the project name. Each environment file holds values that can differ by environment, such as the AWS Region and environment name. Terraform does not choose a variable file from a variable inside Terraform. The pipeline should validate an allow-listed `DEPLOY_ENV` value (`dev`, `uat`, or `prd`) and use it to select `environments/<DEPLOY_ENV>.tfvars`.

The `ecr/` directory is a separate Terraform root that calls the maintained ECR module and creates one repository for the selected environment. The `deployments/ecs-express/` and `deployments/lambda/` directories are reserved for target-specific Terraform roots. They are intentionally not implemented yet; choose a target and add its resources there rather than mixing two runtime types in one state.

Pass the shared and selected environment files to each root. For example, from the repository root, an ECS deployment root would receive paths like `../../common.tfvars` and `../../environments/dev.tfvars` from within its own Terraform working directory. Keep a distinct state for every stack and environment. Do not use local workspace state for team or production deployments.

The current Azure Pipelines YAML is not changed by this example. It does not authenticate to AWS, apply Terraform, or create AWS resources.
