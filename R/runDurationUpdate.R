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

# Generate Other Therapy -----
cli::cli_alert_info("Instantiating Other Therapies Cohort")
other_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_otherpahtherapy")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       other_pah,
                                       name = "pah_durationrx_other",
                                       computeAttrition = TRUE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_other <- cdm$pah_durationrx_other %>%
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
summaryDurationUpdateOther <- cdm$pah_cohort_duration_other %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateOther,
                 paste0(outputFolder, "/",
                        "summaryDurationUpdateOther_", CDMConnector::cdmName(cdm), ".csv"))


# Generate Combination Therapy -----
cli::cli_alert_info("Instantiating Combination Therapy Cohort")
combo_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_combitherapy")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       combo_pah,
                                       name = "pah_durationrx_combo",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_combo <- cdm$pah_durationrx_combo %>%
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
summaryDurationUpdateCombo <- cdm$pah_cohort_duration_combo %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateCombo,
                 paste0(outputFolder, "/",
                        "summaryDurationUpdateCombo_", CDMConnector::cdmName(cdm), ".csv"
                 ))


#### INGREDIENTS

# # Generate Ambrisentan cohort -----
cli::cli_alert_info("Instantiating Ambrisentan cohort")
ambrisentan_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_ambrisentan")
cdm <- CDMConnector::generateCohortSet(cdm,
                                       ambrisentan_pah,
                                       name = "pah_durationrx_ambrisentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_ambrisentan <- cdm$pah_durationrx_ambrisentan %>%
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
summaryDurationUpdateAmbrisentan <- cdm$pah_cohort_duration_ambrisentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateAmbrisentan,
                 paste0(outputFolder, "/",
                   "summaryDurationUpdateAmbrisentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))


# Generate Bosentans cohort -----
cli::cli_alert_info("Instantiating Bosentan cohort")

bosentan_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_bosentan")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       bosentan_pah,
                                       name = "pah_durationrx_bosentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_bosentan <- cdm$pah_durationrx_bosentan %>%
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
summaryDurationUpdateBosentan <- cdm$pah_cohort_duration_bosentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateBosentan,
                 paste0(outputFolder, "/",
                   "summaryDurationUpdateBosentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Macitentan cohort -----
cli::cli_alert_info("Instantiating Macitentan cohort")
macitentan_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_macitentan")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       macitentan_pah,
                                       name = "pah_durationrx_macitentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_macitentan <- cdm$pah_durationrx_macitentan %>%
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
summaryDurationUpdateMacitentan <- cdm$pah_cohort_duration_macitentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateMacitentan,
                 file.path(outputFolder, paste0(
                   "summaryDurationUpdateMacitentan_", CDMConnector::cdmName(cdm), ".csv"
                 )))

# Generate Sildenafil cohort -----
cli::cli_alert_info("Instantiating Sildenafil cohort")
sildenafil_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_sildenafil")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       sildenafil_pah,
                                       name = "pah_durationrx_sildenafil",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_sildenafil <- cdm$pah_durationrx_sildenafil %>%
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
summaryDurationUpdateSildenafil <- cdm$pah_cohort_duration_sildenafil %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )
readr::write_csv(summaryDurationUpdateSildenafil,
                 paste0(outputFolder, "/",
                   "summaryDurationUpdateSildenafil_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Sitaxentan cohort -----
cli::cli_alert_info("Instantiating Sitaxentan cohort")
sitaxentan_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_sitaxentan")

cdm <- CDMConnector::generateCohortSet(cdm,
                                       sitaxentan_pah,
                                       name = "pah_durationrx_sitaxentan",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_sitaxentan <- cdm$pah_durationrx_sitaxentan %>%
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
summaryDurationUpdateSitaxentan <- cdm$pah_cohort_duration_sitaxentan %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateSitaxentan,
                 paste0(outputFolder, "/",
                   "summaryDurationUpdateSitaxentan_", CDMConnector::cdmName(cdm), ".csv"
                 ))

# Generate Tadalafil cohort -----
cli::cli_alert_info("Instantiating Tadalafil cohort")
tadalafil_pah <- readCohortSet(here::here("cohorts", "pah_duration_update")) %>%
  filter(cohort_name == "Rx_tadalafil")
cdm <- CDMConnector::generateCohortSet(cdm,
                                       tadalafil_pah,
                                       name = "pah_durationrx_tadalafil",
                                       computeAttrition = FALSE,
                                       overwrite = TRUE)

cdm$pah_cohort_duration_tadalafil <- cdm$pah_durationrx_tadalafil %>%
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
summaryDurationUpdateTadalafil <- cdm$pah_cohort_duration_tadalafil %>%
  summariseResult(
    strata =  list(c("age_group"),
                   c("sex")),
    variables = list(numeric = c("duration")),
    functions = list(numeric = c("median", "min", "q25", "q75", "max")),
    minCellCount = 5
  )

readr::write_csv(summaryDurationUpdateTadalafil,
                   paste0(outputFolder, "/",
                     "summaryDurationUpdateTadalafil_", CDMConnector::cdmName(cdm), ".csv"
                   ))
