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

# Demographics ----
cli::cli_alert_info("Summarising demographics")
summaryDemographics <- cdm$pah_cohort %>%
  PatientProfiles::summariseCharacteristics(
    ageGroup = list(c(1, 17),
                    c(18, 44),
                    c(45, 64),
                    c(65, 150)),
    minCellCount = 5
  )
readr::write_csv(summaryDemographics, paste0(outputFolder, "/",
  "summaryDemographics_", CDMConnector::cdmName(cdm), ".csv"))

# Large Scale Characterization
# Conditions
cli::cli_alert_info("Instantiating comorbidities cohort")
comorbidities <- CodelistGenerator::codesFromCohort(path = here("cohorts",
                                                                "pah_comorbidities"), cdm = cdm)

cdm <- CDMConnector::generateConceptCohortSet(cdm = cdm,
                                              name = "pah_comorbid",
                                              conceptSet = comorbidities,
                                              limit = "all",
                                              end = "event_end_date",
                                              overwrite = TRUE)
gc()
rm(comorbidities)

# Summary Conditions --------
cli::cli_alert_info("Summarising comorbidities")
summaryComorbidity <- cdm$pah_cohort %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list("Comorbidities" = list(
      targetCohortTable = "pah_comorbid",
      value = "flag",
      window = list(c(-999999, -1),
                    c(-365, -1),
                    c(-30, -1),
                    c(0, 0))
    )
    ),
    minCellCount = 5
  )
readr::write_csv(summaryComorbidity %>% suppressCounts(minCellCount = 5),
                 paste0(outputFolder, "/", "summaryComorbidity_",
                        cdmName(cdm), ".csv"))

# Medications

cli::cli_alert_info("Instantiating medications cohort")
medications <- CodelistGenerator::codesFromCohort(path = here("cohorts",
                                                              "pah_medications"),
                                                  cdm = cdm)

cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "pah_medication",
                                                         conceptSetList = medications)

gc()
rm(comorbidities)

# Summary Medications --------
cli::cli_alert_info("Summarising medications")
summaryMedications <- cdm$pah_cohort %>%
  summariseCharacteristics(
    strata =  list(c("age_group"),
                   c("sex")),
    tableIntersect = list(),
    cohortIntersect = list("Medications" = list(
      targetCohortTable = "pah_medication",
      value = "flag",
      window = list(c(-999999, -1),
                    c(-365, -1),
                    c(-30, -1),
                    c(0, 0))
    )
    ),
    minCellCount = 5
  )
readr::write_csv(summaryMedications %>% suppressCounts(minCellCount = 5),
          paste0(outputFolder, "/", "summaryMedications_",
                 cdmName(cdm), ".csv"))
