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

library(CDMConnector)
library(dplyr)

# Ingredients
cli::cli_alert_info("Instantiating Duration Cohorts")
CohortDefinitionSet <- readCohortSet(here::here("cohorts", "pah_duration_update"))
cdm <- CDMConnector::generateCohortSet(cdm,
                                       CohortDefinitionSet,
                                       name = "pah_durations_update",
                                       computeAttrition = TRUE,
                                       overwrite = TRUE)

cohort_id <- cohortSet(cdm$pah_durations_update) %>% collect()
o_therapy_id <- cohort_id %>%
  filter(cohort_name == "Rx_otherpahtherapy") %>%
  pull("cohort_definition_id")
combination_id <- cohort_id %>%
  filter(cohort_name == "Rx_combitherapy") %>%
  pull("cohort_definition_id")
ambrisentan_id <- cohort_id %>%
  filter(cohort_name == "Rx_ambrisentan") %>%
  pull("cohort_definition_id")
bosentan_id <- cohort_id %>%
  filter(cohort_name == "Rx_bosentan") %>%
  pull("cohort_definition_id")
macitentan_id  <- cohort_id %>%
  filter(cohort_name == "Rx_macitentan") %>%
  pull("cohort_definition_id")
sildenafil_id <- cohort_id %>%
  filter(cohort_name == "Rx_sildenafil") %>%
  pull("cohort_definition_id")
sitaxentan_id <- cohort_id %>%
  filter(cohort_name == "Rx_sitaxentan") %>%
  pull("cohort_definition_id")
tadalafil_id <- cohort_id %>%
  filter(cohort_name == "Rx_tadalafil") %>%
  pull("cohort_definition_id")

# Other Therapies -----
cli::cli_alert_info("Summary Duration Other Therapies")
summaryDurationOther <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == o_therapy_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )

readr::write_csv(summaryDurationOther,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationOther_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Combo -----
cli::cli_alert_info("Summary Duration Combo")
summaryDurationCombo <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == combination_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )

readr::write_csv(summaryDurationCombo,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationCombo_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Ambrisentan -----
cli::cli_alert_info("Summary Duration Ambrisentan")
summaryDurationAmbrisentan <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == ambrisentan_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )

readr::write_csv(summaryDurationAmbrisentan,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationAmbrisentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Bosentan -----
cli::cli_alert_info("Summary Duration Bosentan")
summaryDurationBosentan <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == bosentan_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )
readr::write_csv(summaryDurationBosentan,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationBosentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Macitentan -----
cli::cli_alert_info("Summary Duration Macitentan")
summaryDurationMacitentan <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == macitentan_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )

readr::write_csv(summaryDurationMacitentan,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationMacitentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Sildenafil-----
cli::cli_alert_info("Summary Duration Sildenafil")
summaryDurationSildenafil <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == sildenafil_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )
readr::write_csv(summaryDurationSildenafil,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationSildenafil_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Sitaxentan -----
cli::cli_alert_info("Summary Duration Sitaxentan")
summaryDurationSitaxentan <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == sitaxentan_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )

readr::write_csv(summaryDurationSitaxentan,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationSitaxentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Tadalafil -----
cli::cli_alert_info("Summary Duration Tadalafil")
summaryDurationTadalafil <- cdm$pah_durations_update %>%
  filter(cohort_definition_id == tadalafil_id) %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect() %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max"))
  )
readr::write_csv(summaryDurationTadalafil,
                 paste0(outputFolder, "/",
                        "summaryUpdateDurationTadalafil_", CDMConnector::cdmName(cdm), ".csv"
                 ))
