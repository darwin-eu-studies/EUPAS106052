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


if (!dir.exists(outputFolder)) {
  dir.create(outputFolder, recursive = TRUE)
}

cli::cli_text("- Taking cdm snapshot")
readr::write_csv(CDMConnector::snapshot(cdm), paste0(outputFolder, "/",
  "cdm_snapshot_", CDMConnector::cdmName(cdm), ".csv"))


###################
## Main PAH Cohort
cli::cli_alert_info("Instantiating main PAH cohort")
cohortSetMain <- readCohortSet(here::here("cohorts", "main_cohorts")) %>%
  filter(cohort_name == "pah_main_cohort")
cdm <- generateCohortSet(cdm, cohortSetMain, name = "pah_cohort", overwrite = TRUE)

# PAH exclusions  ----
cli::cli_alert_info("Adding demographics (sex and age group) to the table")
cdm$pah_cohort <- cdm$pah_cohort %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150)))

# Ensure first record, age and sex present
# Code atlas (days prior in Atlas)
cli::cli_alert_info("Ensure first record, age and sex present")
cdm$pah_cohort <- cdm$pah_cohort %>%
  dplyr::slice_min(n = 1,
                   order_by = cohort_start_date,
                   by = c("cohort_definition_id", "subject_id")) %>%
  filter(age >= 0 & age <= 150,
         !is.na(sex),
         cohort_start_date >= as.Date("2012-01-01"),
         cohort_start_date <= as.Date("2022-12-31"))%>%
  CDMConnector::record_cohort_attrition("PAH cohort") %>%
  CDMConnector::compute_query()

  attr(cdm$pah_cohort, "cohort_attrition") <- attr(cdm$pah_cohort, "cohort_attrition") %>%
    filter(reason == "PAH cohort") %>%
    mutate(reason_id = 1L) %>%
    CDMConnector::compute_query()

pah_attrition <- cohort_attrition(cdm$pah_cohort) %>%
    collect()
pah_set <- cohortSet(cdm$pah_cohort) %>%
    collect()

write_csv(pah_attrition %>%
            left_join(pah_set, by = "cohort_definition_id") %>%
              mutate(cdm_name = cdmName(cdm)), paste0(outputFolder, "/",
                                                      "pah_cohort_attrition_",
                                                      cdmName(cdm), ".csv"))
###################
## Treatment Cohort
cli::cli_alert_info("Instantiating main PAH cohort treatment")
cohortSetMainTreatment <- readCohortSet(here::here("cohorts", "main_cohorts")) %>%
  filter(cohort_name == "pah_main_treatment_cohort")
cdm <- generateCohortSet(cdm, cohortSetMainTreatment, name = "pah_cohort_treatment", overwrite = TRUE)

# PAH exclusions  ----
cli::cli_alert_info("Adding demographics (sex and age group) to the table")
cdm$pah_cohort_treatment <- cdm$pah_cohort_treatment %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150)))

# Ensure first record, age and sex present
# Code atlas (days prior in Atlas)
cli::cli_alert_info("Ensure first record, age and sex present")
cdm$pah_cohort_treatment <- cdm$pah_cohort_treatment %>%
  dplyr::slice_min(n = 1,
                   order_by = cohort_start_date,
                   by = c("cohort_definition_id", "subject_id")) %>%
  filter(age >= 0 & age <= 150,
         !is.na(sex),
         cohort_start_date >= as.Date("2012-01-01"),
         cohort_start_date <= as.Date("2022-12-31"))%>%
  CDMConnector::record_cohort_attrition("PAH cohort treatment") %>%
  CDMConnector::compute_query()

attr(cdm$pah_cohort_treatment, "cohort_attrition") <- attr(cdm$pah_cohort_treatment, "cohort_attrition") %>%
  filter(reason == "PAH cohort treatment") %>%
  mutate(reason_id = 1L) %>%
  CDMConnector::compute_query()

pah_attrition_treatment <- cohort_attrition(cdm$pah_cohort_treatment) %>%
  collect()
pah_set_treatment <- cohortSet(cdm$pah_cohort_treatment) %>%
  collect()

write_csv(pah_attrition_treatment %>%
            left_join(pah_set, by = "cohort_definition_id") %>%
            mutate(cdm_name = cdmName(cdm)), paste0(outputFolder, "/",
                                                    "pah_treatment_attrition_",
                                                    cdmName(cdm), ".csv"))
