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

# PAH cohort with people who inistiated PDE/ERAS treatment
cli::cli_alert_info("Instantiating Treatments Cohorts")
treatments_pah_h <- CodelistGenerator::codesFromCohort(path = here("cohorts", "pah_treatments_h"),
                                                       cdm = cdm)

# Hospitalisation
# PAH with treatments cohort
cli::cli_alert_info("Instantiating PAH patients w/treatment cohort")
treatments_hosp <- unname(unlist(treatments_pah_h))
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "treatments_hosp",
                                                         conceptSetList = list("hosp_treatment" = treatments_hosp),
                                                         summariseMode = "AllEras")

cdm$pah_treatments_hosp <- cdm$pah_cohort %>%
  addCohortIntersect(targetCohortTable = "treatments_hosp") %>%
  filter(as.numeric(flag_hosp_treatment_0_to_inf) == 1)

cli::cli_alert_info("Instantiating hospitalisation cohort")
cohortDefinitionSet <- readCohortSet(here::here("cohorts", "pah_hosp")) %>%
  filter(cohort_name == "hospitalisation" | cohort_name == "cardio-hosp")
cdm <- generateCohortSet(cdm, cohortDefinitionSet, name = "pah_hosp", overwrite = TRUE)

# Hospitalisation summaries
cli::cli_alert_info("Summarising hospitalisation")
summaryHospitalisation <- cdm$pah_treatments_hosp %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Hospitalisation" = list(
        targetCohortTable = "pah_hosp",
        value = "flag",
        window = list(c(0, 0),
                      c(1, 365),
                      c(1, 1095),
                      c(1, 1825))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryHospitalisation %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryHospitalisation_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Mortality

cli::cli_alert_info("Instantiating mortality cohort")
cohortDefinitionSet <- readCohortSet(here::here("cohorts", "pah_hosp")) %>%
  filter(cohort_name == "mortality")
cdm <- generateCohortSet(cdm, cohortDefinitionSet, name = "pah_death", overwrite = TRUE)

# Mortality summaries
cli::cli_alert_info("Summarising mortality 0")
summaryDeath0 <- cdm$pah_treatments_hosp %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Mortality" = list(
        targetCohortTable = "pah_death",
        value = "flag",
        window = list(c(0, 0))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryDeath0 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryDeath0_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Mortality summaries
cli::cli_alert_info("Summarising mortality 365")
summaryDeath365 <- cdm$pah_treatments_hosp %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Mortality" = list(
        targetCohortTable = "pah_death",
        value = "flag",
        window = list(c(1, 365))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryDeath365 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryDeath365_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Mortality summaries
cli::cli_alert_info("Summarising mortality 1095")
summaryDeath1095 <- cdm$pah_treatments_hosp %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Mortality" = list(
        targetCohortTable = "pah_death",
        value = "flag",
        window = list(c(1, 1095))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryDeath1095 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryDeath1095_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Mortality summaries
cli::cli_alert_info("Summarising mortality 1825")
summaryDeath1825 <- cdm$pah_treatments_hosp %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Mortality" = list(
        targetCohortTable = "pah_death",
        value = "flag",
        window = list(c(1, 1825))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryDeath1825 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryDeath1825_",
                        CDMConnector::cdmName(cdm), ".csv"))
