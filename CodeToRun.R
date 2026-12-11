# Copyright 2026 European Medicines Agency
#
# This software is developed by the DARWIN EU Coordination Centre
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# This study code contains unmodified open source dependencies.

# See instructions.md for dependencies, database setup, and analysis options.

analysis <- Sys.getenv("PAH_ANALYSIS", unset = "main")
if (!analysis %in% c("main", "duration-update")) {
  stop("PAH_ANALYSIS must be 'main' or 'duration-update'.", call. = FALSE)
}

library(CDMConnector)
library(DBI)
library(dplyr)
library(here)
library(CodelistGenerator)
library(DrugUtilisation)
library(RPostgres)
library(SqlRender)
library(PatientProfiles)
library(readr)
library(stringr)
library(cli)
library(TreatmentPatterns)

# database metadata and connection details -----
# login details
user <- Sys.getenv("PAH_DB_USER")
password <- Sys.getenv("PAH_DB_PASSWORD")
port <- Sys.getenv("PAH_DB_PORT")
host <- Sys.getenv("PAH_DB_HOST")
serverDBI <- Sys.getenv("PAH_DB_NAME")

# The name of the schema that contains the OMOP CDM with patient-level data
cdmDatabaseSchema <- Sys.getenv("PAH_CDM_SCHEMA")

# The name of the schema where results tables will be created
cohortDatabaseSchema <- Sys.getenv("PAH_WRITE_SCHEMA")

# CDM version
cdm_version <- Sys.getenv("PAH_CDM_VERSION")

# Define an output folder
outputFolder <- Sys.getenv("PAH_OUTPUT_DIR", here::here("results"))

# Database connection details -----
db <- DBI::dbConnect(
  RPostgres::Postgres(),
  dbname = serverDBI,
  port = port,
  host = host,
  user = user,
  password = password
)

cdm <- CDMConnector::cdm_from_con(con = db,
                                  cdm_schema = cdmDatabaseSchema,
                                  write_schema = cohortDatabaseSchema,
                                  cdm_version = cdm_version)

source(here::here("R", "cohortGeneration.R"))

if (analysis == "duration-update") {
  source(here::here("R", "runDurationUpdate.R"))
} else {
  source(here::here("R", "runDemographics.R"))
  source(here::here("R", "runTreatments.R"))
  source(here::here("R", "runIngredients.R"))
  source(here::here("R", "runDuration.R"))
  source(here::here("R", "runHospitalisation.R"))
  source(here::here("R", "runMortality.R"))
  source(here::here("R", "runPatterns.R"))
}
