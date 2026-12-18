# No-op Terraform example

This configuration declares only a Terraform version requirement. It has no providers or resources, so it creates and changes no infrastructure.

From the repository root, initialize, validate, and preview the configuration:

```text
terraform -chdir=src/terraform-noop init
terraform -chdir=src/terraform-noop validate
terraform -chdir=src/terraform-noop plan
```

The plan should report that there are no changes to make.

The root Azure Pipelines definition installs Terraform 1.17.3 with the `TerraformInstaller@1` task and runs these checks. The Azure DevOps organization must have the Terraform extension installed.
