### basic cleaning

### removing weird character in a lot of the names, and making GEOID character
town_schools_by_grade <- town_schools_by_grade %>% 
    mutate(across(kindergarten:twelfth, ~ gsub(intToUtf8(160), " ", .x)))

town_schools_by_grade$GEOID <- as.character(town_schools_by_grade$GEOID)
median_household_income$GEOID <- as.character(median_household_income$GEOID)
median_house_value$GEOID <- as.character(median_house_value$GEOID)

### issue with \n instead of space
hunterdon_school_expenditures_24_25 <- hunterdon_school_expenditures_24_25 %>%
    mutate(schoolname = gsub("\n", " ", schoolname))

###########################################################################################
### cleaning datasets (mainly taking out symbols like %, $, etc.) and making numeric

### making % actually numeric
hunterdon_disability_24_25 <- hunterdon_disability_24_25 %>%
    mutate(across(economically_disadvantaged_students:migrant_students, ~
                    as.numeric(gsub("%", "", .x))))

hunterdon_staff_counts_24_25 <- hunterdon_staff_counts_24_25 %>%
  mutate(school_totalstaff = as.numeric(gsub("There is no data available for this school year.", 
                                             0, school_totalstaff)))

### using only all students, not by any subgroups, and making columns numeric
hunterdon_ela_performance_24_25 <- hunterdon_ela_performance_24_25 %>%
              filter(studentgroup == "All Students") %>% 
              mutate(across(participationrate_school:federalproficiencyrate_school, ~
                            as.numeric(gsub("%", "", .x))))

### making % numeric
hunterdon_math_performance_24_25 <- hunterdon_math_performance_24_25 %>%
              filter(studentgroup == "All Students") %>% 
              mutate(across(participationrate_school:federalproficiencyrate_school, ~
                              as.numeric(gsub("%", "", .x))))

### making per pupil costs a number, making numeric and NAs 0
hunterdon_school_expenditures_24_25 <- hunterdon_school_expenditures_24_25 %>%
    filter(!schoolname %in% c("District Level Total Expenditures")) %>%
    mutate(across(federal_per_pupcst:total_per_pupcst, ~
                    as.numeric(
                      gsub("\\$", "", 
                           gsub(",", "", .x)) ) )) %>%
    mutate(across(federal_per_pupcst:total_per_pupcst, ~
                    replace_na(.x, 0)))

### making % numeric
hunterdon_graduation_24_25 <- hunterdon_graduation_24_25 %>%
    select(countycode:four_year_graduationratefederal_school) %>%
    mutate(four_year_graduationratestate_school =
             as.numeric(gsub("%", "", 
                             four_year_graduationratestate_school)),
           four_year_graduationratefederal_school =
             as.numeric(gsub("%", "", 
                             four_year_graduationratefederal_school)))

### making % numeric
hunterdon_grad_ready_24_25 <- hunterdon_grad_ready_24_25 %>%
    select(countycode:mathgraduationreadypct_school) %>%
    mutate(elagraduationreadypct_school =
             as.numeric(gsub("%", "", 
                             elagraduationreadypct_school)),
           mathgraduationreadypct_school =
             as.numeric(gsub("%", "", 
                             mathgraduationreadypct_school)))

###########################################################################################
### cleaning + making new columns

### adding districts central office numbers to all schools
hunterdon_school_expenditures_24_25 <- hunterdon_school_expenditures_24_25 %>%
    group_by(district_id) %>%
    mutate(across(federal_per_pupcst:total_per_pupcst, ~
                    .x + .x[schoolname == "District-Central Office"])) %>%
    ungroup() %>%
    filter(schoolname != "District-Central Office")

### counting how many grades a school has
hunterdon_enrollment_24_25$grades <- 
    rowSums(hunterdon_enrollment_24_25 %>% select(gradekg:grade12) > 2, 
            na.rm = TRUE)
### getting average enrollment per grade
hunterdon_enrollment_24_25$avg_grade_size <- 
    rowSums((hunterdon_enrollment_24_25 %>% select(gradekg:grade12)) *
              (hunterdon_enrollment_24_25 %>% select(gradekg:grade12) > 2), 
            na.rm = TRUE) /
    hunterdon_enrollment_24_25$grades

### making % numeric and adding degree and advanced degree columns
hunterdon_teacher_edu_24_25 <- hunterdon_teacher_edu_24_25 %>%
    filter(`teachers/admins` == "Teachers") %>% 
    mutate(across(bachelors:doctoral, ~
                    as.numeric(gsub("%", "", .x))),
           degree = bachelors + masters + doctoral,
           advanced_degree = masters + doctoral)

### SAT scores by high school, changing column names and getting average total SAT
hunterdon_sat_24_25 <- hunterdon_sat_24_25 %>%
    select(countycode:averagescore_school) %>%
    pivot_wider(names_from = subject,
                values_from = averagescore_school) %>%
    rename(math_SAT = Math,
           read_write_SAT = 'Reading and Writing') %>%
    mutate(math_SAT = as.numeric(math_SAT),
           read_write_SAT = as.numeric(read_write_SAT),
           total_SAT = math_SAT + read_write_SAT) %>%
    filter(!is.na(total_SAT))

###########################################################################################
### creating new datasets

### only any workers focused on student mental health
hunterdon_mental_health_24_25 <- hunterdon_staff_counts_24_25 %>%
    filter(staffcategory %in% c("School Counselors",
                                "School Psychologists",
                                "School Social Workers")) %>%
    group_by(schoolname) %>%
    summarise(mental_health_workers = sum(school_totalstaff))

### making Hunterdon students per mental health workers
hunterdon_mhw_24_25 <- hunterdon_mental_health_24_25 %>%
  left_join(hunterdon_enrollment_24_25 %>%
              select(schoolname, total),
            join_by(schoolname)) %>%
  mutate(mhw_per_100stud = 100 * (mental_health_workers / total),
         schoolname = gsub(" District", "", schoolname))

### making Hunterdon students per teacher
hunterdon_stud_per_teach_24_25 <- hunterdon_teacher_exp_24_25 %>%
                                select(schoolname:teachercount_school) %>%
                                left_join(hunterdon_enrollment_24_25 %>%
                                              select(schoolname, total),
                                          join_by(schoolname)) %>%
                                mutate(stud_per_teach = total / teachercount_school)

### making % actually numeric, getting % non-english
hunterdon_non_english_24_25 <- hunterdon_language_24_25 %>%
    rename(prcnt_students = "students%") %>%
    mutate(prcnt_students = as.numeric(gsub("%", "", prcnt_students))) %>%
    pivot_wider(names_from = homelanguage,
                values_from = prcnt_students) %>%
    mutate(across(English:Spanish, ~ replace_na(.x, 0)),
           tot = English + Others + Spanish,
           non_english = Others + Spanish)


### getting all HS metrics into one dataset
hunterdon_hs_numbers_24_25 <- hunterdon_graduation_24_25 %>%
                              left_join(hunterdon_grad_ready_24_25 %>% 
                                          select(schoolname, 
                                                 elagraduationreadypct_school,
                                                 mathgraduationreadypct_school), 
                                        join_by(schoolname)) %>%
                              left_join(hunterdon_sat_24_25 %>% 
                                          select(schoolname, math_SAT, read_write_SAT, total_SAT), 
                                        join_by(schoolname)) %>%
                              filter(districtname != "Hunterdon County Vocational School District") %>%
                              mutate(schoolname = gsub(" District", "", schoolname))


  