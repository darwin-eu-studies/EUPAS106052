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

# Monotherapy with ERAS
cli::cli_alert_info("Instantiating Treatments Cohorts")
cohortSetTreatments <- readCohortSet(here::here("cohorts", "pah_treatments"))
cdm <- generateCohortSet(cdm, cohortSetTreatments, name = "pah_treatments", overwrite = TRUE)

# Treatments summaries 0
cli::cli_alert_info("Summarising Treatments 0")
summaryTreatments0 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments",
        value = "flag",
        window = list(c(0, 0))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryTreatments0 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryTreatments0_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Treatments summaries 30
cli::cli_alert_info("Summarising Treatments 30")
summaryTreatments30 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments",
        value = "flag",
        window = list(c(1, 30))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryTreatments30 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryTreatments30_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Treatments summaries 90
cli::cli_alert_info("Summarising Treatments 90")
summaryTreatments90 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments",
        value = "flag",
        window = list(c(1, 90))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryTreatments90 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryTreatments90_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Treatments summaries 365
cli::cli_alert_info("Summarising Treatments 365")
summaryTreatments365 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Treatments" = list(
        targetCohortTable = "pah_treatments",
        value = "flag",
        window = list(c(1, 365))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryTreatments365 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryTreatments365_",
                        CDMConnector::cdmName(cdm), ".csv"))

## Ingredients
cli::cli_alert_info("Instantiating ingredients cohorts")
pah_ingredients <- CodelistGenerator::codesFromCohort(path = here("cohorts", "pah_ingredients"),
                                                      cdm = cdm)
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "pah_ingredients",
                                                         conceptSetList = pah_ingredients)

# Summarising ingredients 0 -----
cli::cli_alert_info("Summarising Ingredients")
summaryIngredients0 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Ingredients" = list(
        targetCohortTable = "pah_ingredients",
        value = "flag",
        window = list(c(0, 0))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryIngredients0 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryIngredients0_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Summarising ingredients 30 -----
cli::cli_alert_info("Summarising Ingredients")
summaryIngredients30 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Ingredients" = list(
        targetCohortTable = "pah_ingredients",
        value = "flag",
        window = list(c(1, 30))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryIngredients30 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryIngredients30_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Summarising ingredients 90 -----
cli::cli_alert_info("Summarising Ingredients")
summaryIngredients90 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Ingredients" = list(
        targetCohortTable = "pah_ingredients",
        value = "flag",
        window = list(c(1, 90))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryIngredients90 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryIngredients90_",
                        CDMConnector::cdmName(cdm), ".csv"))

# Summarising ingredients 365 -----
cli::cli_alert_info("Summarising Ingredients")
summaryIngredients365 <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Ingredients" = list(
        targetCohortTable = "pah_ingredients",
        value = "flag",
        window = list(c(1, 365))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryIngredients365 %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryIngredients365_",
                        CDMConnector::cdmName(cdm), ".csv"))
