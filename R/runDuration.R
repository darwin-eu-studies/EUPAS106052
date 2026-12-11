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

# Duration cohorts -----
cli::cli_alert_info("Instantiating ERAs cohort")
cohortDefinitionSet <- readCohortSet(here::here("cohorts", "pah_duration"))
eras_pah <- cohortDefinitionSet %>% filter(cohort_name == "eras")
cdm <- CDMConnector::generateCohortSet(cdm,
                                       eras_pah,
                                       name = "pah_durationy_eras",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

# Adding duration column
cdm$pah_cohort_duration_eras <- cdm$pah_durationy_eras %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# ERAS -----
cli::cli_alert_info("Summary Duration ERAS")
summaryDurationERAS <- cdm$pah_cohort_duration_eras %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numericVariables = c("duration")),
    functions = list(numericVariables = c("median", "min", "q25", "q75", "max"))
  )

readr::write_csv(summaryDurationERAS,
                 paste0(outputFolder, "/",
                   "summaryDurationERAS_", CDMConnector::cdmName(cdm), ".csv"))


# Generate PDEs cohort -----
cli::cli_alert_info("Instantiating PDE cohort")
pde_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "pdes")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       pde_pah,
                                       name = "pah_durationy_pde",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_pde <- cdm$pah_durationy_pde %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# PDE -----
cli::cli_alert_info("Summary Duration PDE")
summaryDurationPDE <- cdm$pah_cohort_duration_pde %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationPDE,
                 paste0(outputFolder, "/",
                   "summaryDurationPDE_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Other Therapy -----
cli::cli_alert_info("Instantiating Other Therapies Cohort")
other_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "o_therapy")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       other_pah,
                                       name = "pah_durationy_other",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_other <- cdm$pah_durationy_other %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# PDE -----
cli::cli_alert_info("Summary Duration Other Therapies")
summaryDurationOther <- cdm$pah_cohort_duration_other %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationOther,
                 paste0(outputFolder, "/",
                        "summaryDurationOther_", CDMConnector::cdmName(cdm), ".csv"
                 ))


# Generate Combination Therapy -----
cli::cli_alert_info("Instantiating Combination Therapy Cohort")
combo_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "co_therapy")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       combo_pah,
                                       name = "pah_durationy_combo",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_combo <- cdm$pah_durationy_combo %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# COMBO -----
cli::cli_alert_info("Summary Duration Combination Therapies")
summaryDurationCombo <- cdm$pah_cohort_duration_combo %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationCombo,
                 paste0(outputFolder, "/",
                        "summaryDurationCombo_", CDMConnector::cdmName(cdm), ".csv"
                 ))


#### INGREDIENTS

# # Generate Ambrisentan cohort -----
cli::cli_alert_info("Instantiating Ambrisentan cohort")
ambrisentan_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "ambrisentan")
cdm <- CDMConnector::generateCohortSet(cdm,
                                       ambrisentan_pah,
                                       name = "pah_durationy_ambrisentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_ambrisentan <- cdm$pah_durationy_ambrisentan %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# Ambrisentan -----
cli::cli_alert_info("Summary Duration Ambrisentan")
summaryDurationAmbrisentan <- cdm$pah_cohort_duration_ambrisentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationAmbrisentan,
                 paste0(outputFolder, "/",
                   "summaryDurationAmbrisentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))


# Generate Bosentans cohort -----
cli::cli_alert_info("Instantiating Bosentan cohort")

bosentan_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "bosentan")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       bosentan_pah,
                                       name = "pah_durationy_bosentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_bosentan <- cdm$pah_durationy_bosentan %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date") + 1) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# bosentan -----
cli::cli_alert_info("Summary Duration bosentan")
summaryDurationBosentan <- cdm$pah_cohort_duration_bosentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationBosentan,
                 paste0(outputFolder, "/",
                   "summaryDurationBosentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Macitentan cohort -----
cli::cli_alert_info("Instantiating Macitentan cohort")
macitentan_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "macitentan")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       macitentan_pah,
                                       name = "pah_durationy_macitentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_macitentan <- cdm$pah_durationy_macitentan %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# Macitentan -----
cli::cli_alert_info("Summary Duration Macitentan")
summaryDurationMacitentan <- cdm$pah_cohort_duration_macitentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationMacitentan,
                 file.path(outputFolder, paste0(
                   "summaryDurationMacitentan_", CDMConnector::cdmName(cdm), ".csv"
                 )))

# Generate Sildenafil cohort -----
cli::cli_alert_info("Instantiating Sildenafil cohort")
sildenafil_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "sildenafil")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       sildenafil_pah,
                                       name = "pah_durationy_sildenafil",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_sildenafil <- cdm$pah_durationy_sildenafil %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# Sildenafil -----
cli::cli_alert_info("Summary Duration Sildenafil")
summaryDurationSildenafil <- cdm$pah_cohort_duration_sildenafil %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )
readr::write_csv(summaryDurationSildenafil,
                 paste0(outputFolder, "/",
                   "summaryDurationSildenafil_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Sitaxentan cohort -----
cli::cli_alert_info("Instantiating Sitaxentan cohort")
sitaxentan_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "sitaxentan")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       sitaxentan_pah,
                                       name = "pah_durationy_sitaxentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_sitaxentan <- cdm$pah_durationy_sitaxentan %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# Sitaxentan -----
cli::cli_alert_info("Summary Duration Sitaxentan")
summaryDurationSitaxentan <- cdm$pah_cohort_duration_sitaxentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationSitaxentan,
                 paste0(outputFolder, "/",
                   "summaryDurationSitaxentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Tadalafil cohort -----
cli::cli_alert_info("Instantiating Tadalafil cohort")
tadalafil_pah <- readCohortSet(here::here("cohorts", "pah_duration")) %>%
  filter(cohort_name == "tadalafil")
cdm <- CDMConnector::generateCohortSet(cdm,
                                       tadalafil_pah,
                                       name = "pah_durationy_tadalafil",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_tadalafil <- cdm$pah_durationy_tadalafil %>%
  addDemographics(ageGroup = list(c(1, 17),
                                  c(18, 44),
                                  c(45, 64),
                                  c(65, 150))) %>%
  addCohortIntersect(targetCohortTable = "pah_cohort") %>%
  mutate(duration = !!datediff("cohort_start_date", "cohort_end_date")) %>%
  filter(as.numeric(`flag_pah_main_cohort_0_to_inf`) == 1) %>%
  collect()

# Tadalafil -----
cli::cli_alert_info("Summary Duration Tadalafil")
summaryDurationTadalafil <- cdm$pah_cohort_duration_tadalafil %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationTadalafil,
                   paste0(outputFolder, "/",
                     "summaryDurationTadalafil_", CDMConnector::cdmName(cdm), ".csv"
                   ))
