# Parquet and Data Ecosystem Governance

## Scope

This chapter introduces column-oriented data storage and tools used to discover, govern, and trace data across systems.

## Apache Parquet

[Apache Parquet](https://parquet.apache.org/docs/) is a column-oriented file format designed for efficient analytical storage and query processing.

- organizes data by columns rather than rows;
- uses compression and encoding to reduce storage size;
- supports predicate pushdown and efficient column reads;
- is widely used with data lakes and analytical engines;
- requires a schema and compatible tooling.

## Medallion Architecture

The **medallion architecture** is a data design pattern that organizes datasets into layers as their structure and quality are progressively improved. The common names are **Bronze**, **Silver**, and **Gold**. It is a pattern, not a file format, product, or mandatory standard; teams can adapt it to their data and operational needs.

| Layer | Typical purpose |
| --- | --- |
| Bronze | Preserve data as it arrives from source systems, with enough context to trace and reprocess it. |
| Silver | Clean, validate, standardize, and combine data for reliable downstream use. |
| Gold | Publish curated, often aggregated datasets for specific business or analytical needs. |

These are logical roles, not necessarily three separate copies of every dataset. The pattern does not automatically make data correct, secure, or transactional: pipelines must implement validation and access controls, and the storage technology must provide any required transaction guarantees. In particular, raw Bronze data can still contain sensitive information and needs appropriate protection.

The pattern connects to the other topics in this chapter:

- Parquet can store data in any layer, but Parquet alone does not define the layers or transformations.
- OpenMetadata can document the datasets, owners, definitions, and quality information.
- OpenLineage can record which jobs and datasets produced each layer.
- A semantic model can define consistent business meaning for curated Gold data.

See the [Medallion lakehouse architecture overview](https://docs.databricks.com/aws/en/lakehouse/medallion) for one vendor's detailed example. The exact layer boundaries and rules vary between implementations.

## Enterprise Master Data

**Master data** describes important business entities shared by multiple processes and systems, such as customers, products, suppliers, and locations. This differs from **transaction data**, which records events such as orders, payments, or deliveries. **Master Data Management (MDM)** is the organizational practice of keeping this shared data consistently defined, governed, and usable across the enterprise.

An MDM effort commonly establishes:

- agreed definitions and accountable data owners or stewards;
- identifiers and rules for matching records that may describe the same entity;
- validation, deduplication, and conflict-resolution rules;
- controls for access, change history, and distributing updates to consuming systems.

A **golden record** is a reconciled view assembled from one or more source records. It is not automatically perfect or the sole source of truth: teams need explicit rules for deciding which sources and attributes are authoritative, how conflicts are resolved, and how changes are audited. MDM can be implemented with different architectures; it does not necessarily require one central database.

MDM and the medallion pattern answer different questions. MDM asks how an organization identifies and governs shared entities. Medallion layers describe how datasets are progressively refined. A lakehouse pipeline may produce or consume mastered customer or product data in its Silver or Gold layer, but master data is not another medallion layer.

See [Master Data Management](https://www.ibm.com/think/topics/master-data-management) for an overview of common domains and practices.

## Development, UAT, and Production Data

Separate environments let teams test data changes before consumers rely on them in production. **UAT** means user acceptance testing: people who use or depend on a system confirm that it behaves as required. Environment names and implementations vary, but each should have an explicit purpose and access policy.

| Environment | Purpose | Data and access |
| --- | --- | --- |
| Development | Build and test changes quickly. | Prefer synthetic or appropriately de-identified data; isolate developer schemas, credentials, and write access from production. |
| UAT or staging | Check that integrated workflows and business expectations are satisfied before release. | Use representative data shape and quality. Use production-derived data only when approved and protected under the organization's privacy and security rules. |
| Production | Serve trusted data to live applications, reports, and other consumers. | Restrict changes to reviewed deployments and authorized identities; monitor data quality and freshness. |

Non-production environments should not become uncontrolled copies of production. Separate credentials and storage boundaries, choose test data deliberately, and set refresh and retention rules. If a change passes checks in development and UAT, promote the versioned transformation and configuration through a controlled release; do not treat a successful test as permission to overwrite production data directly.

## Data Producers, Consumers, and Contracts

A **data producer** creates or updates a dataset; a **data consumer** depends on it, for example a report, model, or application. A data contract is an agreement about the dataset's interface and expectations. Depending on the use, it can record:

- schema, data types, and the meaning of fields;
- keys, uniqueness, nullability, and valid-value rules;
- who owns the dataset and how consumers are notified about changes;
- expected update frequency and freshness;
- which changes are compatible and which require a coordinated migration.

Producers should test data before publishing it. Consumers should avoid depending on undocumented details, check that data is current and compatible, and report failures clearly. Before changing a shared dataset, identify downstream consumers through documentation and lineage, announce breaking changes, and allow time for consumers to migrate. A schema test cannot prove that business meaning is correct, so producers and consumers still need to agree on definitions.

## Transformation Tools: dbt and SQLMesh

[dbt](https://docs.getdbt.com/docs/introduction) and [SQLMesh](https://sqlmesh.readthedocs.io/en/stable/) are examples of tools for defining and operating data transformations. They help teams turn source datasets into downstream models and check the results, but they do not replace data ownership, privacy rules, or agreement between producers and consumers.

- dbt projects define models and data tests; model contracts can check that selected models produce their declared columns and types. Environment and deployment features depend on how the project is run, including whether it uses the dbt platform.
- SQLMesh provides isolated development environments and plans that show proposed model changes and their effects before applying them to a target environment.

These features can help make changes safer, but the team must still choose representative test data, define meaningful checks, protect production access, and review the plan before release. Compare the [dbt data tests](https://docs.getdbt.com/docs/build/data-tests), [dbt model contracts](https://docs.getdbt.com/docs/mesh/govern/model-contracts), [SQLMesh environments](https://sqlmesh.readthedocs.io/en/stable/concepts/environments/), and [SQLMesh plans](https://sqlmesh.readthedocs.io/en/stable/concepts/plans/) documentation.

## Apache Ossie

[Apache Ossie](https://ossie.apache.org/) is an open specification for exchanging semantic models across analytics, business intelligence (BI), and AI tools. A semantic model describes the business meaning of data, including datasets, fields, relationships, and metrics.

- provides a common, vendor-neutral format for sharing model definitions;
- aims to reduce inconsistencies when different tools interpret the same business metrics;
- uses a YAML-based specification and supports vendor-specific extensions;
- complements data catalogues and lineage systems rather than replacing them.

## OpenMetadata

[OpenMetadata](https://docs.open-metadata.org/) provides metadata management for data discovery, documentation, ownership, lineage, quality, and governance.

- catalogues data assets and their definitions;
- records ownership and stewardship;
- exposes lineage and data quality information;
- helps teams understand what data exists and whether it is trusted.

## OpenLineage

[OpenLineage](https://openlineage.io/docs/) provides an open standard for representing data lineage.

- describes jobs, datasets, runs, and relationships;
- connects producers and consumers of data;
- helps explain how a result was created;
- supports lineage without requiring every platform to use the same internal model.

## How These Topics Fit Together

These concepts and tools address different parts of a data system:

- Parquet stores analytical data efficiently;
- the medallion pattern organizes data into progressively refined layers;
- enterprise master data establishes consistent shared entities across systems;
- environment and contract practices manage changes between producers and consumers;
- dbt and SQLMesh help build and validate data transformations;
- Apache Ossie describes and exchanges the business meaning of data across tools;
- OpenMetadata describes and governs data assets;
- OpenLineage records how datasets move and transform;

They should be studied together as parts of the modern data lifecycle, but they are not interchangeable.
