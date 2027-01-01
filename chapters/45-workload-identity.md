# Workload Identity and Access

## Scope

This chapter explains why applications and developers need identities, how environments separate identity and access, and how traditional Windows and modern cloud or federated systems solve the same problem.

## Why Workloads Need Identity

A workload is any application, service, script, job, pipeline, or operating-system process that performs work and accesses protected resources.

Workloads should have identities because passwords, embedded keys, and shared accounts:

- are difficult to rotate;
- are easy to copy or expose;
- do not provide a clear ownership boundary;
- cannot easily prove which workload performed an action;
- do not isolate development, test, and production environments.

A workload identity should be issued to the workload rather than stored as a shared credential in source code. It should have the smallest privileges required and should be usable only in an approved context.

## Developer-Machine Identity

A developer should normally sign in to cloud and source systems with a personal identity protected by multi-factor authentication (MFA). That identity should authorize development actions, not production secrets.

Developer workflows may use:

- a personal account for human authentication;
- device and application credentials for local tools;
- temporary cloud credentials;
- SSH or Git credentials for source control;
- role-based elevation for approved environments.

Developer credentials must not be copied into application configuration or committed to source control.

## Environment Separation

Development, UAT, and production should use separate identities and generally separate credentials and access policies.

- development may allow broad access to disposable resources;
- UAT should represent test behavior and protected data more realistically;
- production should require strong approval, restricted access, and short-lived credentials;
- failure in development should not grant access to production.

Identity and access management (IAM) boundaries, subscriptions, accounts, projects, resource groups, networks, and secret stores should reinforce this separation.

## Windows and On-Premises Identity

Historically, Windows workloads could rely on Active Directory domains and machine or service accounts.

### gMSA

A [group Managed Service Account (gMSA)](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/group-managed-service-accounts/group-managed-service-accounts-overview) provides a managed Windows service identity for approved machines.

Advantages include:

- automatic password management;
- controlled membership;
- no human-maintained application password;
- auditability within the Windows domain.

gMSAs can be appropriate for Windows services, scheduled tasks, IIS application pools, and SQL Server integrations.

### IIS

[IIS application pools](https://learn.microsoft.com/en-us/iis/manage/configuring-security/application-pool-identities) should run as a dedicated, restricted identity rather than a shared administrative account.

When IIS needs to access resources:

- use the application-pool identity or a suitable gMSA;
- grant access through the Windows or domain authorization model;
- separate development, UAT, and production application-pool identities;
- avoid storing passwords in web configuration or source control.

### SQL Server

SQL Server applications should normally use dedicated database identities or [integrated Windows authentication](https://learn.microsoft.com/en-us/sql/relational-databases/security/choose-an-authentication-mode?view=sql-server-ver17) rather than shared SQL credentials.

On-premises designs may use Windows integrated authentication with service identities and database-specific permissions. [Azure SQL authentication](https://learn.microsoft.com/en-us/azure/azure-sql/database/authentication-aad-overview?view=azuresql) and other cloud SQL services use their own supported identity and IAM integrations.

## Cloud and Federated Identity

Modern systems use identity providers and authorization platforms to issue temporary workload credentials.

Examples include:

- [Microsoft Entra workload identities](https://learn.microsoft.com/en-us/entra/workload-id/workload-identities-overview) for applications and workloads in Microsoft and Azure environments;
- [AWS IAM roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html) and identity policies;
- [Google Cloud service accounts](https://cloud.google.com/iam/docs/service-account-overview) and IAM;
- [Kubernetes service accounts](https://kubernetes.io/docs/concepts/security/service-accounts/) integrated with cloud identity;
- [GitHub Actions OpenID Connect (OIDC)](https://docs.github.com/en/actions/security-for-github-actions/security-hardening-your-deployments/about-security-hardening-with-openid-connect) or CI/CD identities that receive short-lived deployment credentials.

The workload should prove its environment and receive a token or role with only the required scope.

### Self-Hosted Identity Experiments

[Keycloak](https://www.keycloak.org/) is an open-source identity and access management server that supports OpenID Connect, OAuth 2.0, and SAML. It can provide a self-hosted identity provider for exploring application sign-in, tokens, and identity federation. Treat it as a learning option, not a replacement for the managed workload identity recommended by a production platform.

## Entra ID

Microsoft Entra ID can issue identities for users, applications, managed identities, service principals, and workloads. See the [workload identities overview](https://learn.microsoft.com/en-us/entra/workload-id/workload-identities-overview).

[Managed identities](https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview) can be used for Azure resources without storing application secrets. [Workload identity federation](https://learn.microsoft.com/en-us/entra/workload-id/workload-identity-federation) can allow external systems or CI/CD pipelines to exchange a trusted assertion for a short-lived Azure credential.

## Azure DevOps Pipelines to AWS

Azure DevOps can issue an OpenID Connect (OIDC) token for a pipeline job. AWS Security Token Service (STS) can exchange that token for short-lived credentials for an IAM role. This avoids saving long-lived AWS access keys in Azure DevOps.

The setup has two parts: Azure DevOps provides the token and service connection, and AWS trusts that token through an IAM OIDC identity provider and role. This section covers only the AWS-side steps. For the full flow, see [the AWS Toolkit federation walkthrough](https://aws.amazon.com/blogs/modernizing-with-aws/how-to-federate-into-aws-from-azure-devops-using-openid-connect/).

### Before changing AWS

Ask an AWS administrator to perform these steps or grant the required IAM permissions. Creating the identity provider and role requires permission to manage IAM identity providers and roles.

First, configure an Azure DevOps AWS service connection to use OIDC and note its exact name. The AWS Toolkit for Azure DevOps version 1.15.0 or later supports this flow. Run a small pipeline task with that service connection to obtain these three values from its log:

- **Issuer**: the Azure DevOps token URL, normally `https://vstoken.dev.azure.com/<organization-guid>`.
- **Audience**: `api://AzureADTokenExchange`.
- **Subject**: the service-connection identity, normally `sc://<organization-name>/<project-name>/<service-connection-name>`.

The organization GUID in the issuer is not the organization name in the subject. Copy the values from the token log; do not guess them. The initial pipeline run may fail because AWS is not configured yet. Do not share or publish the token itself.

### Add the IAM OIDC identity provider

In the AWS Management Console, open **IAM → Identity providers**, then choose **Add provider**:

1. Select **OpenID Connect**.
2. Enter the issuer URL from the pipeline log as the provider URL.
3. Enter `api://AzureADTokenExchange` as the audience.
4. Create the provider and note its ARN. The role trust policy will refer to this provider.

An OIDC identity provider tells AWS which issuer it can trust. It does not grant that issuer access to AWS resources by itself.

### Create a role with a narrow trust policy

In **IAM → Roles**, create a role for **Web identity**. Select the OIDC provider just created and the `api://AzureADTokenExchange` audience. In the role's trust policy, allow `sts:AssumeRoleWithWebIdentity` only when both the audience and subject match the values for this pipeline service connection.

The trust policy has this shape. Replace every example account, organization, project, and service-connection value with the values for your setup:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::123456789012:oidc-provider/vstoken.dev.azure.com/00000000-0000-0000-0000-000000000000"
      },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "vstoken.dev.azure.com/00000000-0000-0000-0000-000000000000:aud": "api://AzureADTokenExchange",
          "vstoken.dev.azure.com/00000000-0000-0000-0000-000000000000:sub": "sc://ExampleOrganization/ExampleProject/aws-oidc-federation"
        }
      }
    }
  ]
}
```

Use the provider ARN AWS created. In both condition keys, use the issuer hostname and organization GUID without `https://`. Keep the `sub` condition exact: it limits role assumption to one service connection. Do not replace it with a wildcard.

### Separate environments and name them clearly

Use a separate Azure DevOps service connection and AWS deployment role for each environment. Each service connection points to the matching role ARN, and each role's trust policy names that connection's exact subject. This makes it easier to limit permissions and protect production.

| Environment | Azure DevOps service connection | AWS IAM role |
| --- | --- | --- |
| dev | `aws-oidc-dev` | `azdo-app-deploy-dev` |
| uat | `aws-oidc-uat` | `azdo-app-deploy-uat` |
| prd | `aws-oidc-prd` | `azdo-app-deploy-prd` |

Authorize only the intended pipeline to use each service connection. Add approvals and branch or environment checks for `prd`. You can start with `dev` and add the other environments later.

The OIDC provider is different from these roles. Reuse one provider for the Azure DevOps issuer in each AWS account. If dev, uat, and prd use separate AWS accounts, add the provider to each account. If they share an account, the same provider can be used by all three roles.

The **trust policy** controls who can assume the role. The role's **permissions policy** controls what an assumed role can do. For background on AWS identities and policies, see the [AWS Toolkit IAM guidance](https://docs.aws.amazon.com/vsts/latest/userguide/security-iam.html). For the first identity check, leave the role without application permissions. Later, attach only the actions and resources required by the deployment, such as access to a specific ECR repository. Do not attach administrator access.

### Choose separate deployment and runtime roles

The Azure DevOps OIDC role is a **deployment role**. It is used by pipeline jobs to publish or change AWS resources. Applications use different **runtime roles** after they start. Do not give the pipeline role the permissions that the running application needs, or give the application permission to deploy itself.

| Workload or service | Role and purpose | Starting permissions |
| --- | --- | --- |
| Azure DevOps pipeline | Use a separate OIDC deployment role for each environment, such as dev and production. | Grant only the deployment actions needed by that environment. If the pipeline must pass roles to AWS services, restrict `iam:PassRole` to the exact runtime or infrastructure role ARNs and the intended service. |
| ECS Express Mode | Its infrastructure role lets ECS configure supporting infrastructure. Its task execution role lets ECS/Fargate pull the image, write logs, and retrieve configured secrets. The container's application uses a separate [ECS task role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task-iam-roles.html) for its own AWS API calls. Follow the [Express Mode role setup](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/express-service-overview.html). | `AmazonECSTaskExecutionRolePolicy` is a common starting point for the task execution role. Add only the app permissions the task needs to its task role. |
| AWS Lambda | Give each function a Lambda execution role for its runtime access. | `AWSLambdaBasicExecutionRole` provides basic CloudWatch Logs access. Add only the function's required AWS actions and resource ARNs. |
| Amazon ECR | ECR is a registry, not an application role. Give the pipeline deployment role permission to push to the specific repository. For ECS image pulls, give the ECS task execution role the required pull access. | Scope repository actions to the repository ARN. `ecr:GetAuthorizationToken` must use `Resource: "*"`, while image upload actions can be scoped to the target repository. See [ECR IAM policy examples](https://docs.aws.amazon.com/AmazonECR/latest/userguide/security_iam_id-based-policy-examples.html). |
| Amazon RDS for Aurora | The application runtime identity connects to the database; it should not receive permission to create or modify database infrastructure. | With [IAM database authentication](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/UsingWithRDS.IAMDBAuth.html), grant `rds-db:connect` only for the specific DB cluster resource ID and database user. Also create that database user and grant its SQL privileges. Alternatively, retrieve a database password from one specific Secrets Manager secret. |

The exact deployment permissions depend on whether the pipeline uses Terraform, CloudFormation, or another deployment tool, and on which features it configures. Start with the narrow resource actions needed by the chosen method. Review the [ECS task execution role](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_execution_IAM_role.html), [Lambda execution role](https://docs.aws.amazon.com/lambda/latest/dg/lambda-intro-execution-role.html), and the AWS Toolkit's [OIDC federation walkthrough](https://aws.amazon.com/blogs/modernizing-with-aws/how-to-federate-into-aws-from-azure-devops-using-openid-connect/) before applying policies. Validate policies with IAM Access Analyzer and test with a non-production environment first.

After the AWS provider and role exist, rerun the Azure DevOps identity-check task. A successful `aws sts get-caller-identity` confirms that the pipeline assumed the expected role; it does not confirm that the role has permission to deploy. Add and test the deployment permissions as a separate step.

## SPIFFE and SPIRE

[SPIFFE](https://spiffe.io/docs/latest/spiffe-about/overview/) is an open identity standard for workloads.

- a SPIFFE ID identifies a workload;
- a SPIFFE Verifiable Identity Document (SVID) is a short-lived identity document or credential;
- workloads authenticate with SVIDs instead of fixed secrets;
- trust is tied to platform-attested workload properties.

[SPIRE](https://spiffe.io/docs/latest/spire-about/spire-concepts/) is a SPIFFE implementation that can issue workload identities across machines and orchestrators. It helps in heterogeneous or distributed environments, such as containers and Kubernetes.

## Identity Patterns

Common patterns include:

- local developer identity: sign in as a person, use MFA, and elevate when necessary;
- Windows workload identity: gMSA and Active Directory authorization;
- IIS workload identity: dedicated application-pool identity;
- database access: integrated Windows authentication or a dedicated database identity;
- cloud workload identity: managed identity or role;
- CI/CD identity: federated short-lived identity;
- distributed workload identity: SPIFFE/SPIRE or another platform identity model.

## Guiding Principle

Where the platform supports them, prefer short-lived, automatically issued credentials. Otherwise, use a managed and regularly rotated identity with least privilege. In either case, audit its use and keep credentials out of source code.
