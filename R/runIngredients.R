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

## Ingredients
cli::cli_alert_info("Instantiating ingredients cohorts")
pah_ingredients <- CodelistGenerator::codesFromCohort(path = here("cohorts", "pah_ingredients"),
                                                      cdm = cdm)
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "pah_ingredients",
                                                         conceptSetList = pah_ingredients)

# Summarising ingredients -----
cli::cli_alert_info("Summarising Ingredients")
summaryIngredients <- cdm$pah_cohort_treatment %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list(
      "Ingredients" = list(
        targetCohortTable = "pah_ingredients",
        value = "flag",
        window = list(c(0, 0),
                      c(1, 30),
                      c(1, 90),
                      c(1, 365))
      )),
    minCellCount = 5
  )
readr::write_csv(summaryIngredients %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryIngredients_",
                        CDMConnector::cdmName(cdm), ".csv"))
