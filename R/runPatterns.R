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

outputFolder_class <- paste0(outputFolder, "/", "class_tp_", CDMConnector::cdmName(cdm))
if (!dir.exists(outputFolder_class)) {
  dir.create(outputFolder_class, recursive = TRUE)
}

outputFolder_med <- paste0(outputFolder, "/", "med_tp_", CDMConnector::cdmName(cdm))
if (!dir.exists(outputFolder_med)) {
  dir.create(outputFolder_med, recursive = TRUE)
}

cli::cli_alert_info("Instantiating treatment cohorts")
treatmentClasses <- CodelistGenerator::codesFromCohort(path = here::here("cohorts", "pah_classes"),
                                                           cdm = cdm)
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "pah_cohort_classes",
                                                         conceptSetList = treatmentClasses)
gc()
rm(treatmentClasses)

# class level treatment patterns -----
cli::cli_text("Combining cohorts for class level treatment patterns")
class_cohorts <- cohortSet(cdm$pah_cohort_classes) %>%
  collect() %>%
  inner_join(cohortCount(cdm$pah_cohort_classes),
             join_by(cohort_definition_id)) %>%
  filter(number_subjects > 0) # make sure at least someone appears
class_cohort_id <- class_cohorts %>% pull("cohort_definition_id")
class_cohort_name <- class_cohorts %>% pull("cohort_name")

cdm$tp_class <- cdm$pah_cohort_classes %>%
  inner_join(data.frame(cohort_definition_id = class_cohort_id), copy = TRUE,
             by = "cohort_definition_id")
cdm$tp_class <- cdm$tp_class %>%
  union_all(cdm$pah_cohort_treatment %>%
              select("cohort_definition_id","subject_id",
                     "cohort_start_date", "cohort_end_date") %>%
              mutate(cohort_definition_id = cohort_definition_id * 100)) %>%
  computeQuery()

# class level treatment patterns -----
cli::cli_text("Running class level treatment patterns")
cohorts_tp <- bind_rows(
  attr(cdm$pah_cohort_classes, "cohort_set") %>%
    collect() %>%
    filter(cohort_definition_id %in% class_cohort_id),
  attr(cdm$pah_cohort_treatment, "cohort_set") %>%
    mutate(cohort_definition_id = cohort_definition_id * 100) %>%
    collect())

cohorts <- data.frame(
  cohortId = cohorts_tp$cohort_definition_id ,
  cohortName = cohorts_tp$cohort_name,
  type = c(rep("event",
               length(cohorts_tp$cohort_definition_id) - 1),
           "target"))

# Compute pathways
class_pathways <- computePathways(
  cohorts = cohorts,
  cohortTableName = "tp_class",
  cdm = cdm,
  includeTreatments = "startDate",
  periodPriorToIndex = 0,
  minEraDuration = 0,
  eraCollapseSize = 30,
  combinationWindow = 30,
  minPostCombinationDuration = 30,
  filterTreatments = "First",
  maxPathLength = 5,
  addNoPaths = TRUE
)

export(
  andromeda = class_pathways,
  outputPath = outputFolder_class,
  ageWindow = c(0,17,44,64,150),
  minFreq = 1,
  archiveName = NULL
)

# generate treatment cohorts -----
cli::cli_alert_info("Instantiating treatment cohorts")
treatments_cs <- CodelistGenerator::codesFromCohort(path = here::here("cohorts", "pah_ingredients"),
                                                        cdm = cdm)
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "pah_tp_ingredients",
                                                         conceptSetList = treatments_cs)
gc()
rm(treatments_cs)

# med level treatment patterns -----
cli::cli_text("Combining cohorts for med level treatment patterns")
med_cohorts <- cohortSet(cdm$pah_tp_ingredients) %>%
  collect() %>%
  inner_join(cohortCount(cdm$pah_tp_ingredients),
             join_by(cohort_definition_id)) %>%
  filter(number_subjects > 0) # make sure at least someone appears
med_cohort_id <- med_cohorts %>% pull("cohort_definition_id")
med_cohort_name <- med_cohorts %>% pull("cohort_name")

cdm$tp_med <- cdm$pah_tp_ingredients  %>%
  inner_join(data.frame(cohort_definition_id = med_cohort_id), copy = TRUE,
             by = "cohort_definition_id") %>%
  computeQuery()

cdm$tp_med <- cdm$tp_med %>%
  union_all(cdm$pah_cohort_treatment %>%
              select("cohort_definition_id","subject_id",
                     "cohort_start_date", "cohort_end_date") %>%
              mutate(cohort_definition_id = cohort_definition_id * 100)) %>%
  computeQuery()


# med level treatment patterns -----
cli::cli_text("Running med level treatment patterns")
cohorts_tp <- bind_rows(
  attr(cdm$pah_tp_ingredients, "cohort_set") %>%
    collect() %>%
    filter(cohort_definition_id %in% med_cohort_id),
  attr(cdm$pah_cohort_treatment, "cohort_set") %>%
    mutate(cohort_definition_id = cohort_definition_id * 100) %>%
    collect())

cohorts <- data.frame(
  cohortId = cohorts_tp$cohort_definition_id ,
  cohortName = cohorts_tp$cohort_name,
  type = c(rep("event",
               length(cohorts_tp$cohort_definition_id) - 1),
           "target"))

# Compute pathways
med_pathways <- computePathways(
  cohorts = cohorts,
  cohortTableName = "tp_med",
  cdm = cdm,
  includeTreatments = "startDate",
  periodPriorToIndex = 0,
  minEraDuration = 0,
  eraCollapseSize = 30,
  combinationWindow = 30,
  minPostCombinationDuration = 30,
  filterTreatments = "First",
  maxPathLength = 5,
  addNoPaths = TRUE
)

export(
  andromeda = med_pathways,
  outputPath = outputFolder_med,
  ageWindow = c(0,17,44,64,150),
  minFreq = 1,
  archiveName = NULL
)
