# Database Schema Migrations

A database schema describes the structure of stored data: tables, columns, indexes, and relationships. A **schema migration** is a reviewed change that moves a database from one known structure to another. Keeping migrations in version control makes database changes repeatable across development, test, and production environments.

## PostgreSQL and Its Client

[PostgreSQL](https://www.postgresql.org/) is a database server. [`psql`](https://www.postgresql.org/docs/current/app-psql.html) is a command-line client that sends SQL to a PostgreSQL server and displays its results.

For local practice, run PostgreSQL using the [official container image](https://hub.docker.com/_/postgres). The image includes the server and command-line tools. A migration runner can also use a separate, smaller Alpine-based image containing the PostgreSQL client, without running a database server in that container. Pin image versions and keep persistent database files in a volume; the container itself is not a backup.

A SQL migration script can be inspected or applied with a PostgreSQL client. Keep database credentials outside the image and source repository, and do not expose a development database to networks that do not need access to it.

## Entity Framework Core Migrations

[EF Core migrations](https://learn.microsoft.com/en-us/ef/core/managing-schemas/migrations/) record changes to an Entity Framework model and generate schema operations for a database provider. They fit a project where the EF model is the agreed source of truth for the database.

The EF command-line tools can generate a SQL script between two migration points:

```text
dotnet ef migrations script FromMigration ToMigration
```

Replace `FromMigration` with the last migration already applied and `ToMigration` with the target migration. Use `0` as the starting point for a new database. The script can be reviewed and handed to a deployment process or database administrator rather than having the application change a production schema at startup.

EF Core can also generate a migration bundle for automated deployment. Regardless of the approach, inspect generated changes and test them against a representative database: a generated operation can drop data or take locks even when the code change looked small.

## Other Migration Tools

EF Core is not the only option. Teams may use a separate database-change tool when SQL is the primary source of truth, several applications share a database, or database changes are managed independently of one ORM:

- [Atlas](https://atlasgo.io/) supports declarative schema management and versioned migrations.
- [Flyway](https://documentation.red-gate.com/flyway/flyway-concepts/migrations) tracks ordered versioned and repeatable migrations, commonly written as SQL scripts.
- [Liquibase Community](https://www.liquibase.com/community) manages ordered changesets and supports SQL, XML, JSON, and YAML changelogs.

These tools solve related but different workflow needs; evaluate database support, review and approval process, migration history, licensing, and deployment integration. Avoid having EF Core and another tool independently own the same schema history. If ownership is split, define exactly which tables or changes each tool manages.

## Schema Migrations and Database Engine Upgrades

A schema migration changes the structure or contents of a database. A database engine upgrade changes the database software version. They are separate operations and may need separate plans: an application can require a schema migration even when the engine version stays the same, or an engine upgrade can affect the application without changing its schema.

Managed database services may offer in-place upgrades or a blue/green process, where a new database environment is prepared before traffic is switched over. These options have provider-specific compatibility requirements, limitations, and downtime risks. Test the application against the target engine version, rehearse the upgrade and cutover, and keep a recovery plan. For examples, see the [Amazon RDS upgrade](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_UpgradeDBInstance.Upgrading.html) and [blue/green deployment](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/blue-green-deployments.html) guidance.

## Safer Schema Changes

Schema changes can affect running applications and existing data. Before applying a migration to production:

- generate a script or deployment artifact and review it;
- test it against a copy of representative data and measure its runtime and locking behavior;
- use a deployment identity with schema-change permissions, separate from the application's runtime identity;
- prepare backups and a recovery plan, remembering that a rollback script cannot always restore deleted data;
- use an expand-and-contract sequence for changes that must work while old and new application versions overlap.

For example, adding a new column, deploying code that can use it, backfilling data, and only later removing an old column can be safer than changing the column in one step. The right sequence depends on the database, data volume, and deployment strategy.

## Choosing a Starting Point

For a small .NET application whose EF model owns the schema, start with EF Core migrations and generate reviewed SQL for deployment. Consider Atlas, Flyway, or Liquibase when the team needs a database-centered workflow or supports multiple application stacks. Choose one clear source of truth, then teach its migration history and deployment process alongside the application code.
