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

These tools solve different parts of a data system:

- Parquet stores analytical data efficiently;
- Apache Ossie describes and exchanges the business meaning of data across tools;
- OpenMetadata describes and governs data assets;
- OpenLineage records how datasets move and transform;

They should be studied together as parts of the modern data lifecycle, but not as interchangeable file formats or products.
