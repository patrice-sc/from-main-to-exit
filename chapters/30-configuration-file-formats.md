# JSON, JSONC, TOML, and YAML

## Scope

This chapter compares common text formats used for configuration, application settings, packages, and automation.

## JSON

JSON is a strict, language-independent data format widely used by APIs and tools.

- supports objects, arrays, strings, numbers, booleans, and null;
- does not support comments;
- does not support trailing commas;
- is easy for machines to parse;
- can be inconvenient for large human-edited configuration files.

## JSONC

JSONC means JSON with Comments. It keeps JSON-like structure while allowing comments and often trailing commas.

- useful for developer-edited settings;
- not universally standardized;
- support depends on the tool that reads it;
- is not strict JSON when it contains comments or trailing commas; consumers must support JSONC or remove those extensions before strict JSON parsing.

## TOML

TOML is designed to be clear for human-edited configuration.

- has explicit sections and key-value pairs;
- supports comments;
- has native date and time types;
- is less concise for deeply nested data;
- is widely used in package and build configuration.

## YAML

YAML is widely used for automation, infrastructure, deployment, and CI/CD configuration.

- is compact and supports nested structures;
- supports comments;
- can represent mappings, sequences, and scalar values;
- has complex rules and implicit type conversion;
- is prone to indentation and data-type mistakes;
- should be validated with schema-aware tooling.

## Choosing a Format

- use JSON for strict machine exchange and APIs;
- use JSONC for editor settings and human-maintained JSON-like configuration;
- use TOML for readable application and package configuration;
- use YAML for automation and infrastructure when nesting and tooling support are needed.

Before choosing a format, consider comments, validation, schema support, nesting, tooling, and whether the file is primarily read by people or machines.
