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

# ERAS
cli::cli_alert_info("Instantiating ERAS Cohorts")
cohortSetTreatmentsERAS <- readCohortSet(here::here("cohorts", "pah_treatments")) %>%
  filter(cohort_name == "eras")

cdm <- generateCohortSet(cdm, cohortSetTreatmentsERAS, name = "pah_treatments_eras", overwrite = TRUE)

cli::cli_alert_info("Summarising ERAS")
summaryTreatmentsERAS <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments_eras",
        value = "flag",
        window = list(c(0, 0),
                      c(1, 30),
                      c(1, 90),
                      c(1, 365))
      ))
  )
readr::write_csv(summaryTreatmentsERAS,
                 paste0(outputFolder, "/", "summaryTreatmentsERAS_",
                        CDMConnector::cdmName(cdm), ".csv"))

# PDE
cli::cli_alert_info("Instantiating PDEs Cohorts")
cohortSetTreatmentsPDE <- readCohortSet(here::here("cohorts", "pah_treatments")) %>%
  filter(cohort_name == "pdes")

cdm <- generateCohortSet(cdm, cohortSetTreatmentsPDE, name = "pah_treatments_pdes", overwrite = TRUE)

cli::cli_alert_info("Summarising PDEs")
summaryTreatmentsPDE <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments_pdes",
        value = "flag",
        window = list(c(0, 0),
                      c(1, 30),
                      c(1, 90),
                      c(1, 365))
      ))
  )
readr::write_csv(summaryTreatmentsPDE,
                 paste0(outputFolder, "/", "summaryTreatmentsPDE_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Combination Therapy
cli::cli_alert_info("Instantiating Combination Therapy Cohorts")
cohortSetTreatmentsCo <- readCohortSet(here::here("cohorts", "pah_treatments")) %>%
  filter(cohort_name == "co_therapy")

cdm <- generateCohortSet(cdm, cohortSetTreatmentsCo, name = "pah_treatments_co", overwrite = TRUE)

cli::cli_alert_info("Summarising Combination Therapy")
summaryTreatmentsCombo <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments_co",
        value = "flag",
        window = list(c(0, 0),
                      c(1, 30),
                      c(1, 90),
                      c(1, 365))
      ))
  )
readr::write_csv(summaryTreatmentsCombo,
                 paste0(outputFolder, "/", "summaryTreatmentsCombo_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Other Therapy
cli::cli_alert_info("Instantiating Other Therapy Cohorts")
cohortSetTreatmentsOther <- readCohortSet(here::here("cohorts", "pah_treatments")) %>%
  filter(cohort_name == "o_therapy")

cdm <- generateCohortSet(cdm, cohortSetTreatmentsOther, name = "pah_treatments_other", overwrite = TRUE)

cli::cli_alert_info("Summarising Combination Therapy")
summaryTreatmentsOther <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments_other",
        value = "flag",
        window = list(c(0, 0),
                      c(1, 30),
                      c(1, 90),
                      c(1, 365))
      ))
  )
readr::write_csv(summaryTreatmentsOther,
                 paste0(outputFolder, "/", "summaryTreatmentsOther_",
                        CDMConnector::cdmName(cdm), ".csv"))
