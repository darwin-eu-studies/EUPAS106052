# Run the study

Open `EUPAS106052.Rproj` from the repository root. The original dependency lockfile records R 4.3.1. Install `renv` and restore the study packages from `renv.lock`:

```r
renv::restore(packages = c(
  "CDMConnector", "DBI", "dplyr", "here", "CodelistGenerator",
  "DrugUtilisation", "RPostgres", "SqlRender", "PatientProfiles", "readr",
  "stringr", "cli", "TreatmentPatterns", "tidyr", "purrr"
))
renv::load()
```

Set the following environment variables in your local environment. Use a PostgreSQL database with an OMOP CDM and its vocabulary. The account needs read access to the CDM schema and read and write access to a separate schema for the study tables.

| Variable | Value |
| --- | --- |
| `PAH_DB_HOST`, `PAH_DB_PORT`, `PAH_DB_NAME` | PostgreSQL host, port, and database name |
| `PAH_DB_USER`, `PAH_DB_PASSWORD` | Connection credentials |
| `PAH_CDM_SCHEMA` | Schema containing the OMOP CDM and vocabulary |
| `PAH_WRITE_SCHEMA` | Writable schema for the study tables |
| `PAH_CDM_VERSION` | CDM version, such as `5.4` |
| `PAH_OUTPUT_DIR` | Optional output directory. The default is `results/` |
| `PAH_ANALYSIS` | `main` for the main analysis (default) or `duration-update` for the revised duration analysis |

Run `source("CodeToRun.R")` from the repository root. To run the revised duration analysis, set `Sys.setenv(PAH_ANALYSIS = "duration-update")` before sourcing the same script. Use a fresh writable schema for each run to avoid table-name conflicts with an earlier run.

The repository includes the study's Snowflake-specific scripts. For Snowflake, use a Snowflake DBI connection in `CodeToRun.R` and make these substitutions in the selected analysis:

| Analysis | Replace | With |
| --- | --- | --- |
| `main` | `R/runTreatments.R` and `R/runIngredients.R` | `R/runTreatmentsSnowFlake.R` |
| `main` | `R/runHospitalisation.R` | `R/runHospitalisationSnowFlake.R` |
| `duration-update` | `R/runDurationUpdate.R` | `R/runDurationSnowflake.R` |
