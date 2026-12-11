
### function to get variable by grade for each town
by_grade_join <- function(data_joining, variable) {
  
  ### take school names and variable I want, making sure numeric
  data_joining <- data_joining %>%
                  select(schoolname, {{variable}})
  
  ### pivot my towns by grade dataset so I do 1 join instead of 1 for every grade
  new_dataset <- town_schools_by_grade %>% 
                pivot_longer(kindergarten:twelfth,
                             names_to = "grade",
                             values_to = "schoolname")
  
  ### taking out name discrepancies (District)
  data_joining$schoolname <- gsub(" District", "", data_joining$schoolname)
  
  ### left join to pivot longer school by grade
  new_dataset <- new_dataset %>%
                left_join(data_joining, join_by(schoolname))
  
  ### pivot wider to go back to normal, take mean for when multiple elementary schools in district
  new_dataset <- new_dataset %>%
                select(-schoolname) %>%
                pivot_wider(names_from = grade,
                            values_from = {{variable}},
                            values_fn = mean)
  
  ### return dataset
  return(new_dataset)
}

################################################################################################################
### getting data for every grade in every town (school they go to)

incidents_by_grade <- by_grade_join(hunterdon_incidents_24_25, 
                                    incidentsper100students)

### no Patrick McGaheran for ELA and math
ela_perf_by_grade <- by_grade_join(hunterdon_ela_performance_24_25, 
                                   federalproficiencyrate_school)
math_perf_by_grade <- by_grade_join(hunterdon_math_performance_24_25, 
                                    federalproficiencyrate_school)

st_ratio_by_grade <- by_grade_join(hunterdon_stud_per_teach_24_25, 
                                   stud_per_teach)
per_pup_cst_by_grade <- by_grade_join(hunterdon_school_expenditures_24_25, 
                                      total_per_pupcst)
teach_exp_by_grade <- by_grade_join(hunterdon_teacher_exp_24_25, 
                                    teacheravgyearsexp_school)
teach_adv_degree_by_grade <- by_grade_join(hunterdon_teacher_edu_24_25, 
                                           advanced_degree)
school_size_by_grade <- by_grade_join(hunterdon_enrollment_24_25, 
                                      total)
grade_size_by_grade <- by_grade_join(hunterdon_enrollment_24_25, 
                                     avg_grade_size)
disability_by_grade <- by_grade_join(hunterdon_disability_24_25, 
                                     students_with_disabilities)
non_english_by_grade <- by_grade_join(hunterdon_non_english_24_25, 
                                      non_english)
mh_workers_by_grade <- by_grade_join(hunterdon_mhw_24_25, 
                                     mhw_per_100stud)

################################################################################################################
### checking NAs

sum(is.na(incidents_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(ela_perf_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(math_perf_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(st_ratio_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(per_pup_cst_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(teach_exp_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(teach_adv_degree_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(school_size_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(grade_size_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(disability_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(non_english_by_grade %>% select(kindergarten:twelfth)))
sum(is.na(mh_workers_by_grade %>% select(kindergarten:twelfth)))

################################################################################################################

### getting only high school data
town_high_school <- town_schools_by_grade %>% 
                    distinct(GEOID, twelfth) %>%
                    rename(schoolname = twelfth) %>%
                    left_join(hunterdon_hs_numbers_24_25 %>%
                                select(schoolname,
                                       four_year_graduationratestate_school:total_SAT),
                              join_by(schoolname))

### joining to geom
high_school_town_geom <- hunterdon_towns_geom %>%
                         left_join(town_high_school, join_by(GEOID))

################################################################################################################
### saving to app

write.csv(incidents_by_grade, "app/data/incidents_by_grade.csv", row.names = FALSE)
write.csv(ela_perf_by_grade, "app/data/ela_perf_by_grade.csv", row.names = FALSE)
write.csv(math_perf_by_grade, "app/data/math_perf_by_grade.csv", row.names = FALSE)
write.csv(st_ratio_by_grade, "app/data/st_ratio_by_grade.csv", row.names = FALSE)
write.csv(per_pup_cst_by_grade, "app/data/per_pup_cst_by_grade.csv", row.names = FALSE)
write.csv(teach_exp_by_grade, "app/data/teach_exp_by_grade.csv", row.names = FALSE)
write.csv(teach_adv_degree_by_grade, "app/data/teach_adv_degree_by_grade.csv", row.names = FALSE)
write.csv(school_size_by_grade, "app/data/school_size_by_grade.csv", row.names = FALSE)
write.csv(grade_size_by_grade, "app/data/grade_size_by_grade.csv", row.names = FALSE)
write.csv(disability_by_grade, "app/data/disability_by_grade.csv", row.names = FALSE)
write.csv(non_english_by_grade, "app/data/non_english_by_grade.csv", row.names = FALSE)
write.csv(mh_workers_by_grade, "app/data/mh_workers_by_grade.csv", row.names = FALSE)
write.csv(median_house_value, "app/data/median_house_value.csv", row.names = FALSE)

saveRDS(high_school_town_geom, "app/data/high_school_town_geom.rds")
saveRDS(hunterdon_towns_geom, "app/data/hunterdon_towns_geom.rds")

################################################################################################################
### testing for having schools and numbers labeled in different figure


town_schools_by_grade_long <- town_schools_by_grade %>% 
                              rename(K = kindergarten,
                                     "1st" = first,
                                     "2nd" = second,
                                     "3rd" = third,
                                     "4th" = fourth,
                                     "5th" = fifth,
                                     "6th" = sixth,
                                     "7th" = seventh,
                                     "8th" = eighth,
                                     "9th" = ninth,
                                     "10th" = tenth,
                                     "11th" = eleventh,
                                     "12th" = twelfth) %>%
                              pivot_longer(cols = K:"12th",
                                           names_to = "grade",
                                           values_to = "schoolname") %>%
                              mutate(grade = factor(grade, 
                                                    levels = c("K", "1st", "2nd",
                                                               "3rd", "4th", "5th",
                                                               "6th", "7th", "8th",
                                                               "9th", "10th", "11th",
                                                               "12th")))
                              

ggplot(town_schools_by_grade_long %>% filter(NAME == "Alexandria"),
       aes(x = 1, y = grade, fill = schoolname)) +
  geom_tile(color = "white", linewidth = 1) +
  geom_text(aes(label = schoolname),
            angle = 0,
            size = 3) + 
  scale_y_discrete(limits = rev)


