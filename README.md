# saad_dbt_youtube

A dbt project demonstrating bronze, silver, and gold model layers built on Databricks source tables.

## Project overview

This repository contains a dbt project named `saad_dbt_youtube` with the following layers:

- `models/source/` — source model definitions and source metadata.
- `models/bronze/` — bronze layer models and schema tests.
- `models/silver/` — silver layer models (currently includes placeholder files).
- `models/gold/` — gold layer directory (empty in this repository).
- `tests/` — custom tests and generic test definitions.
- `macros/` — macros used by the dbt project.

## Quick start

1. Install dbt and the Databricks adapter in your Python environment.
2. Create or update a local `profiles.yml` file in this project directory or your `~/.dbt/` directory.
3. Run the dbt parser and models:

```bash
cd c:\Users\hp\projects\dbt\saad_dbt_youtube
.venv\Scripts\Activate.ps1
dbt parse
dbt run
```

4. Run tests:

```bash
dbt test
```

## Recommended dbt commands

- `dbt debug` — verify profile and connection settings.
- `dbt parse` — validate project structure and YAML.
- `dbt run` — build the models.
- `dbt test` — execute schema and data tests.
- `dbt ls` — inspect compiled nodes.

## Notes on profiles and secrets

- `profiles.yml` is intentionally ignored by git.
- Local profile settings should include your Databricks host, HTTP path, token, schema, and target.
- Do not commit your Databricks token or other credentials.

## Current known repository issue fixed

- Fixed indentation in `models/source/source.yml` so the source table metadata is valid YAML.

## Additional notes

- `models/silver/` contains a placeholder model file and may require SQL content to be added before use.
- `models/gold/` is currently empty and can be populated with downstream aggregates or reporting models.

## Files of interest

- `dbt_project.yml` — project configuration and model path definitions.
- `profiles.yml` — local connection profile (ignored by git).
- `models/bronze/` — bronze layer model SQL and tests.
- `models/source/source.yml` — source metadata definitions.
- `tests/generic/generic_non_negative.sql` — custom generic test macro.
- `tests/non_negative_test.sql` — example test query.
- `macros/generate_schema.sql` — helper macro for schema generation.
