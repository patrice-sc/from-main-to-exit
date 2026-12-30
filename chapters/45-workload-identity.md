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
