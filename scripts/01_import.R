library(tidyverse)


person_crash_reports_hunterdon_25 <- read_csv("data/person_crash_reports_hunterdon_25.csv")

### main used datasets with basic filtering
hunterdon_ela_performance_24_25 <- read_csv("data/hunterdon_ela_performance_24_25.csv") %>%
                                   filter(schoolyear == "2024-25")

hunterdon_math_performance_24_25 <- read_csv("data/hunterdon_math_performance_24_25.csv") %>%
                                    filter(schoolyear == "2024-25")

hunterdon_graduation_24_25 <- read_csv("data/hunterdon_graduation_24_25.csv") %>%
                              filter(schoolyear == "2024-25",
                                     studentgroup == "All Students")

hunterdon_grad_ready_24_25 <- read_csv("data/hunterdon_grad_ready_24_25.csv") %>%
                              filter(schoolyear == "2024-25",
                                     studentgroup == "All Students")

hunterdon_incidents_24_25 <- read_csv("data/school_incidents_24_25.csv") %>%
                          filter(countyname == "Hunterdon",
                                 schoolyear == "2024-25")

hunterdon_sat_24_25 <- read_csv("data/school_sat_24_25.csv") %>%
                    filter(countyname == "Hunterdon",
                           schoolyear == "2024-25",
                           test == "SAT")

hunterdon_language_24_25 <- read_csv("data/hunterdon_language_24_25.csv")

hunterdon_disability_24_25 <- read_csv("data/hunterdon_disability_24_25.csv") %>%
                              filter(schoolyear == "2024-25")

### these 2 had a lot of NAs at bottom to clear out
hunterdon_teacher_edu_24_25 <- read_csv("data/hunterdon_teacher_edu_24_25.csv") %>%
                               filter(!is.na(schoolcode))
hunterdon_teacher_exp_24_25 <- read_csv("data/hunterdon_teacher_exp_24_25.csv") %>%
                               filter(!is.na(schoolcode))

hunterdon_enrollment_24_25 <- read_csv("data/enrollment_24_25.csv") %>%
                              filter(countyname == "Hunterdon", 
                                     schoolyear == "2024-25")

hunterdon_school_expenditures_24_25 <- read_csv("data/hunterdon_school_expenditures_24_25.csv") %>%
                                      filter(!is.na(county_id))

### created datasets based on where kids go to school in each town
### https://www.co.hunterdon.nj.us/DocumentCenter/View/16718/2025-Hunterdon-County-Manual
hunterdon_school_feeding <- read_csv("data/hunterdon_school_feeding.csv")
town_schools_by_grade <- read_csv("data/town_schools_by_grade.csv")

median_household_income <- read_csv("data/median_household_income.csv")


hunterdon_hib_24_25 <- read_csv("data/school_hib_24_25.csv") %>%
  filter(countyname == "Hunterdon",
         schoolyear == "2024-25")

hunterdon_ratios_24_25 <- read_csv("data/school_ratios_24_25.csv") %>%
  filter(countyname == "Hunterdon")


