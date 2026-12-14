# app.R
# A base dashboard to edit for your final project. See "Using the Dashboard Template."
# Based on "Hello Shiny!" https://shiny.posit.co/r/gallery/start-simple/faithful/

if (!require("shiny")) {
  install.packages("shiny")
  require("shiny")
}
if (!require("ggrepel")) {
  install.packages("ggrepel")
  require("ggrepel")
}
if (!require("scales")) {
  install.packages("scales")
  require("scales")
}

library(shiny)
library(tidyverse)
library(sf)
library(ggrepel)
library(scales) # for label_comma

# The Data ---------------------------------------------------------------------------------------

incidents_by_grade <- read_csv("data/incidents_by_grade.csv")
ela_perf_by_grade <- read_csv("data/ela_perf_by_grade.csv")
math_perf_by_grade <- read_csv("data/math_perf_by_grade.csv")
st_ratio_by_grade <- read_csv("data/st_ratio_by_grade.csv")
per_pup_cst_by_grade <- read_csv("data/per_pup_cst_by_grade.csv")
teach_exp_by_grade <- read_csv("data/teach_exp_by_grade.csv")
teach_adv_degree_by_grade <- read_csv("data/teach_adv_degree_by_grade.csv")
school_size_by_grade <- read_csv("data/school_size_by_grade.csv")
grade_size_by_grade <- read_csv("data/grade_size_by_grade.csv")
disability_by_grade <- read_csv("data/disability_by_grade.csv")
non_english_by_grade <- read_csv("data/non_english_by_grade.csv")
mh_workers_by_grade <- read_csv("data/mh_workers_by_grade.csv")
median_house_value <- read_csv("data/median_house_value.csv")
hunterdon_towns_geom <- readRDS("data/hunterdon_towns_geom.rds")
high_school_town_geom <- readRDS("data/high_school_town_geom.rds")


### lists for dropdowns
metrics_choices <- list("Median House Value" = median_house_value,
                "Incidents" = incidents_by_grade,
                "ELA Testing Performance" = ela_perf_by_grade,
                "Math Testing Performance" = math_perf_by_grade,
                "Student-Teacher Ratio" = st_ratio_by_grade,
                "Per Pupil Expenditures" = per_pup_cst_by_grade,
                "Avg Teacher Experience" = teach_exp_by_grade,
                "Teacher Advanced Degree %" = teach_adv_degree_by_grade,
                "Mental Health Support" = mh_workers_by_grade,
                "School Size" = school_size_by_grade,
                "Students w/ Disability" = disability_by_grade,
                "Speaking Non-English At Home" = non_english_by_grade,
                "(HS) Graduation Rate" = 'four_year_graduationratefederal_school',
                "(HS) Math Graduation Readiness" = 'mathgraduationreadypct_school',
                "(HS) ELA Graduation Readiness" = 'elagraduationreadypct_school',
                "(HS) Total SAT" = 'total_SAT')

### lists for dropdowns
metric_2_choices <- list("Incidents" = incidents_by_grade,
                        "ELA Testing Performance" = ela_perf_by_grade,
                        "Math Testing Performance" = math_perf_by_grade,
                        "Student-Teacher Ratio" = st_ratio_by_grade,
                        "Per Pupil Expenditures" = per_pup_cst_by_grade,
                        "Avg Teacher Experience" = teach_exp_by_grade,
                        "Teacher Advanced Degree %" = teach_adv_degree_by_grade,
                        "Mental Health Support" = mh_workers_by_grade,
                        "School Size" = school_size_by_grade,
                        "Students w/ Disability" = disability_by_grade,
                        "Speaking Non-English At Home" = non_english_by_grade)

### lists for dropdowns
xy_metrics_choices <- list("Median House Value" = median_house_value,
                        "Incidents" = incidents_by_grade,
                        "ELA Testing Performance" = ela_perf_by_grade,
                        "Math Testing Performance" = math_perf_by_grade,
                        "Student-Teacher Ratio" = st_ratio_by_grade,
                        "Per Pupil Expenditures" = per_pup_cst_by_grade,
                        "Avg Teacher Experience" = teach_exp_by_grade,
                        "Teacher Advanced Degree %" = teach_adv_degree_by_grade,
                        "Mental Health Support" = mh_workers_by_grade,
                        "School Size" = school_size_by_grade,
                        "Students w/ Disability" = disability_by_grade,
                        "Speaking Non-English At Home" = non_english_by_grade)

xy_metric_labels <- list(
  "Median House Value" = "2024 Median Housing Unit Value (in $)",
  "Incidents" = "Incidents Per 100 Students",
  "ELA Testing Performance" = "% Students Meeting Federal ELA Standards",
  "Math Testing Performance" = "% Students Meeting Federal Math Standards",
  "Student-Teacher Ratio" = "Students Per 1 Teacher",
  "Per Pupil Expenditures" = "Per Pupil Expenditures (in $)",
  "Avg Teacher Experience" = "Average Teacher Experience (in Years)",
  "Teacher Advanced Degree %" = "% of Teachers w/ Masters or Better Degree",
  "Mental Health Support" = "Counselors, Psychologists, and Social Workers Per 100 Students",
  "School Size" = "Average School Total Enrollment",
  "Students w/ Disability" = "% of Students w/ Disability",
  "Speaking Non-English At Home" = "% of Students Speaking Non-English Language at Home")

grades_choices <- c("K or Younger" = 0, 
            "1st" = 1, 
            "2nd" = 2, 
            "3rd" = 3, 
            "4th" = 4, 
            "5th" = 5, 
            "6th" = 6, 
            "7th" = 7, 
            "8th" = 8, 
            "9th" = 9, 
            "10th" = 10, 
            "11th" = 11, 
            "12th" = 12)


# The UI (what the reader sees) ------------------------------------------------------------------

ui <- fluidPage(

  titlePanel("Hunterdon County Public School Metrics by Town"),
  p(HTML("<b>For</b>: Current and prospective parents thinking of moving to Hunterdon 
          County, New Jersey")),
  p(HTML("<b>The Decision</b>: Compare Hunterdon municipalities public school systems to 
          find the best town for you to move to for your children's education.")),
  
  
  #####################################################################################
  
  
  h3("Metrics by Town"),
  
  ### choose metric
  selectInput(inputId = "metric", label = "Metric:", choices = names(metrics_choices)),

  ### 75% of browser height
  plotOutput(outputId = "fig_0", height = "75vh"),
  p(HTML("<br>
          This figure colors every town in Hunterdon County from red to white (county average) 
          to green based on the average of the chosen metric for the schools a child 
          would attend living in that town. <br>
          Average is weighted by years attended for a child
          going into kindergarten. For example, in East Amwell students attend East 
          Amwell Township School K-8th (9 years), then Hunterdon Central Regional High 
          School 9th-12th (4 years). So the average for any metric will be 9/13 East Amwell 
          Townships metric and 4/13 Hunterdon Central Regionals metric. If you have older children, I'd recommend
          using the <i>Metrics by Town, # of Kids, and Grade</i> figure at the bottom of this page. <br>
          <b>NOTE</b>: Readington has two different elementary schools for grades K-3rd. Numbers provided use 
                average of both schools.<br>
                Flemington/Raritan has four different elementary schools for grades K-4th. Numbers 
                provided use average of all four schools")),
  
  
  #####################################################################################
  
  
  h3("Town Metrics Scatter"),
  
  ### having x and y in one column, slider in next, width total for screen is 12
  fluidRow(
    column(
      width = 4,
      ### choose metric
      selectInput(inputId = "x_axis", label = "X-Axis:", 
                  choices = names(xy_metrics_choices),
                  selected = "Incidents"),
      selectInput(inputId = "y_axis", label = "Y-Axis:", 
                  choices = names(xy_metrics_choices),
                  selected = "ELA Testing Performance")
    ),
    column(
      width = 4,
      ### slider, min rounded down to nearest 50,000, max up to nearest 50,000
      sliderInput("house_value_range",
        "Median House Value Range:",
        min = 50000 * floor(min(median_house_value$median_house_value, na.rm = TRUE) / 50000),
        max = 50000 * ceiling(max(median_house_value$median_house_value, na.rm = TRUE) / 50000),
        value = range(median_house_value$median_house_value, na.rm = TRUE))
    )
  ),
  
  ### 70% of browser height
  plotOutput(outputId = "fig_xy", height = "70vh"),
  p(HTML("This figure allows you to see each Hunterdon County town across two metrics 
          at once, finding tradeoffs and the best of both worlds. Dashed lines represent county
          average. Meanwhile, the slider allows you to eliminate towns based on median house 
          value, to only look at towns with houses you believe will be in your price range. 
          Note median house value is just one number, and does not take into account 
          variability in prices.")),

  
  #####################################################################################
  
  
  h3("Metrics by Town, # of Kids, and Grade"),
  
  ### having metric and # of kids on same line
  fluidRow(
    column(
      width = 4,
      ### choose metric
      selectInput(inputId = "metric_2", label = "Metric:", 
                  choices = names(metric_2_choices)),
    ),
    column(
      width = 4,
      ### inputs, need the uiOutput part to get the dynamically created kids inputs
      ### having them lineup horizontally, in a row
      selectInput(inputId = "kids", label = "# of Kids:", choices = 1:8)
    )
  ),
  fluidRow(
    uiOutput("dynamic_kids_inputs")
  ),
  
  ### 70% of browser height
  plotOutput(outputId = "fig_1", height = "70vh"),
  p(HTML("<br>
          This figure colors every town in Hunterdon County from red to white (county average) 
          to green based on the chosen metric. Average is weighted by how many total years all 
          children will spend at each school.<br>
          For example, if you input 2 kids, one going into 8th grade and the other going 
          into 12th, the metric average will be taken as weighing the middle school 1/6 and 
          the high school 5/6, as the children will spend in total, 1 year in middle school 
          (8th grade for the younger child), and 5 years in high school 
          (younger child 9th-12th, older child just 12th).<br>
          <b>NOTE</b>: Readington has two different elementary schools for grades K-3rd. Numbers provided are
                an average of both schools.<br>
                Flemington/Raritan has four different elementary schools for grades K-4th. Numbers 
                provided are an average of all four schools")),
  
  
  #####################################################################################
  

  h3("What this dashboard cannot tell you"),
  p(HTML("These metrics can all be excellent proxies for information about schools,
         but they are not perfect. <br>
         All data is based on only the 2024-25 school year, schools can have
         a lucky or unlucky year in certain metrics. <br>
         <b>Median House Value</b>: Can help give an idea of how expensive a town is to
         live in, but obviously each town will have houses above and below median price. 
         Rent prices may also vary. Also plus/minus for median value varies from 20,000 
         up to 85,000. <br>
         <b>Incidents</b>: Incidents can be a good proxy for safety, but reporting can be 
         subpar at schools, especially when they want to look better in this regard. <br>
         <b>Testing Performance</b>: Standardized testing is not always the best method for
         determining how well students are learning. <br>
         <b>Per Pupil Expenditures</b>: Expenditures can be lower for larger schools as they
         can tend to be more efficient with less students. Also schools may have to
         spend money in areas other than just education. <br>
         <b>Avg Teacher Experience</b>: Can be a good proxy for how well teachers enjoy the 
         school, but could also be weighed down with a growing town adding new
         teachers. <br>
         <b>Teacher Advanced Degree %</b>: While this can be a proxy for better qualified
         teachers, much more than degree goes into qualifications. <br>
         <b>Mental Health Workers</b>: More counselors, psychologists, or social workers
         does not guarantee better service for students, as does not take into account
         qualifications or availability. <br>
         <b>Students w/ Disability</b>: Can imply the school has better systems in place for
         students with disabilities, but that is not guaranteed. <br>
         <b>Speaking Non-English At Home</b>: Similar with disability, can imply better community
         and systems in place for those students, but is not guaranteed. <br>
         <b>SAT</b>: Not all students take the SAT, numbers can be inflated in towns where
         not all students are encouraged to do so, and only better students take it. 
         <br>"))
  
)


# The Server (how the figures are made) ----------------------------------------------------------

server <- function(input, output) {
  
  ### simple plot
  output$fig_0 <- renderPlot({
    
    
  if(input$metric == "Median House Value") {
    
    selected_data <- metrics_choices[[input$metric]]
    
    ### just to make sure key matches
    selected_data$GEOID <- as.character(selected_data$GEOID)
    
    ### joining to geom dataset
    metric_geom <- hunterdon_towns_geom %>%
      left_join(selected_data %>% 
                    rename(Average = last_col()) %>%
                    select(GEOID, Average),
                join_by(GEOID))
    
  } else if(input$metric %in% c("(HS) Graduation Rate", "(HS) Math Graduation Readiness",
                                "(HS) ELA Graduation Readiness", "(HS) Total SAT")) {
    
    ### getting wanted data from HS dataset
    metric_geom <- high_school_town_geom %>% 
      rename(Average = all_of(metrics_choices[[input$metric]]) )
    
  } else {
    
    ### getting dataset to use
    selected_data <- metrics_choices[[input$metric]]
    
    ### just to make sure key matches
    selected_data$GEOID <- as.character(selected_data$GEOID)
    
    
    ### getting average
    selected_data$Average <- rowMeans(selected_data %>% select(kindergarten:twelfth),
                                      na.rm = TRUE)
    
    ### joining to geom dataset
    metric_geom <- hunterdon_towns_geom %>%
      left_join(selected_data %>% select(GEOID, Average),
                join_by(GEOID))
  }
    
    ### base plot
    plot <- ggplot(metric_geom) +
      geom_sf(aes(fill = Average)) +
      theme_void() +
      theme(plot.title = element_text(size = 20),
            plot.subtitle = element_text(size = 14),
            plot.caption = element_text(size = 12)) +
      geom_text_repel(aes(geometry = geometry, label = NAME),
                      seed = 111, stat = "sf_coordinates",
                      size = 4, fontface = "bold",
                      force = 0.5)
    
    
    ### changing if red->green or green->red, also no scientific notation
    if(input$metric %in% c("Median House Value", "Incidents", "Student-Teacher Ratio",
                           "School Size")) {
      plot <- plot + 
        scale_fill_gradient2(low = "green", mid = "white", high = "red",
                             midpoint = mean(metric_geom$Average, na.rm = TRUE),
                             labels = scales::label_comma(),
                             guide = guide_colorbar(
                               barheight = 10,
                               barwidth = 2))
    } else {
      plot <- plot + 
        scale_fill_gradient2(low = "red", mid = "white", high = "green",
                             midpoint = mean(metric_geom$Average, na.rm = TRUE),
                             labels = scales::label_comma(),
                             guide = guide_colorbar(
                               barheight = 10,
                               barwidth = 2))
    }
    
    
    ### adding needed titles, subtitles, and captions based on metric
    if(input$metric == "Incidents") {
      plot <- plot +
        labs(title = "2024-25 Incidents Reported Per 100 Students",
             subtitle = "Incidents of Violence, Weapons, Vandalism, Substances, or Bullying",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "ELA Testing Performance") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Meeting Federal ELA Proficiency Standards",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)
                        NOTE: No data available for Patrick McGaheran School (K-2nd for 
                              Clinton Twp). Average taken on available data.")
      
    } else if(input$metric == "Math Testing Performance") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Meeting Federal Math Proficiency Standards",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)
                        NOTE: No data available for Patrick McGaheran School (K-2nd for 
                              Clinton Twp). Average taken on available data.")
      
    } else if(input$metric == "Student-Teacher Ratio") {
      plot <- plot +
        labs(title = "2024-25 Students Per 1 Teacher",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Per Pupil Expenditures") {
      plot <- plot +
        labs(title = "2024-25 School Expenditures (in $) Per Student",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Avg Teacher Experience") {
      plot <- plot +
        labs(title = "2024-25 Average Years of Experience for Teachers",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Teacher Advanced Degree %") {
      plot <- plot +
        labs(title = "2024-25 Percent of Teachers with a Masters or Better Degree",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Mental Health Support") {
      plot <- plot +
        labs(title = "2024-25 Mental Health Support Staff Per 100 Students",
             subtitle = "Staff number counts counselors, psychologists, and social workers",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "School Size") {
      plot <- plot +
        labs(title = "2024-25 Average Total Enrollment at Schools",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Students w/ Disability") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students with a Disability",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Speaking Non-English At Home") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Speaking a Non-English Language at Home",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "Median House Value") {
      plot <- plot +
        labs(title = "2024 Median Housing Unit Value (in $)",
             subtitle = "",
             caption = "SOURCE: United States Census Bureau (2020–2024 ACS 5-Year Estimates)")
      
    } else if(input$metric == "(HS) Graduation Rate") {
      plot <- plot +
        labs(title = "2024-25 Four-Year Graduation Rates",
             subtitle = "According to Federal Standards for Graduation",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "(HS) Math Graduation Readiness") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Ready to Graduate Based on Math Performance",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports).")
      
    } else if(input$metric == "(HS) ELA Graduation Readiness") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Ready to Graduate Based on ELA Performance",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric == "(HS) Total SAT") {
      plot <- plot +
        labs(title = "2024-25 Average Student Score on the SAT",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    }
    
    
    plot
    
  })
  
  
  #####################################################################################
  
  
  output$fig_xy <- renderPlot({
    
    ## getting dataset to use
    x_data <- xy_metrics_choices[[input$x_axis]]
    y_data <- xy_metrics_choices[[input$y_axis]]
    
    ### just to make sure key matches
    median_house_value$GEOID <- as.character(median_house_value$GEOID)
    x_data$GEOID <- as.character(x_data$GEOID)
    y_data$GEOID <- as.character(y_data$GEOID)
    hunterdon_towns_geom$GEOID <- as.character(hunterdon_towns_geom$GEOID)
    
    
    ### getting averages
    if(input$x_axis == "Median House Value") {
      x_data <- x_data %>% rename(Average_x = last_col())
    } else {
      x_data$Average_x <- rowMeans(x_data %>% select(kindergarten:twelfth),
                                   na.rm = TRUE)
    }
    
    if(input$y_axis == "Median House Value") {
      y_data <- y_data %>% rename(Average_y = last_col())
    } else {
      y_data$Average_y <- rowMeans(y_data %>% select(kindergarten:twelfth),
                                   na.rm = TRUE)
    }
    
    
    ### joining to geom dataset
    metric_geom <- hunterdon_towns_geom %>%
      left_join(median_house_value %>% select(GEOID, median_house_value),
                join_by(GEOID)) %>%
      left_join(x_data %>% select(GEOID, Average_x),
                join_by(GEOID)) %>%
      left_join(y_data %>% select(GEOID, Average_y),
                join_by(GEOID))
    
    
    ### color based on if within range or not
    metric_geom <- metric_geom %>% 
      mutate(in_range = (median_house_value >= input$house_value_range[1]) &
               (median_house_value <= input$house_value_range[2]))
    
    
    ###  plot with benchmarks and graying out towns not in range
    plot <- ggplot(metric_geom, aes(x = Average_x, y = Average_y,
                                    color = in_range)) +
      geom_hline(yintercept = mean(metric_geom$Average_y, na.rm = TRUE),
                 linetype = "dashed",
                 color = "grey60",
                 linewidth = 0.6) +
      geom_vline(xintercept = mean(metric_geom$Average_x, na.rm = TRUE),
                 linetype = "dashed",
                 color = "grey60",
                 linewidth = 0.6) +
      geom_point(data = filter(metric_geom, in_range == FALSE), 
                 color = "grey90") +
      geom_point(data = filter(metric_geom, in_range == TRUE), 
                 color = "black") + 
      geom_text_repel(aes(label = NAME,
                          color = in_range),
                      seed = 222,
                      size = 4,
                      fontface = "bold") +
      labs(title = paste0(input$x_axis, " vs. ", input$y_axis),
           x = xy_metric_labels[[input$x_axis]],
           y = xy_metric_labels[[input$y_axis]],
           caption = "SOURCES: NJ DOE (2024-25 School Performance Reports)\n
                               United States Census Bureau (2020–2024 ACS 5-Year Estimates)") +
      theme_minimal() +
      theme(plot.title = element_text(size = 20),
            axis.title = element_text(size = 14),
            plot.subtitle = element_text(size = 14),
            plot.caption = element_text(size = 12,
                                        lineheight = 0.5)) + ### single spacing
      scale_x_continuous(labels = scales::label_comma()) +
      scale_y_continuous(labels = scales::label_comma()) +
      scale_color_manual(values = c("TRUE" = "black", "FALSE" = "grey90"),
                         guide = "none")  ### only for label colors
    
    
    plot
    
  })


  #####################################################################################
  
  
  ### creates n kids inputs, depending on previous # of kids input
  output$dynamic_kids_inputs <- renderUI({
    
    ### apply from 1 to n kids
    lapply(
      1:input$kids, function(i) {
        
        column(4,
               ### ask what grade kid n is going into
               selectInput(inputId = paste0("kid_", i, "_grade"),
                           label = paste0("Kid ", i, " Going Into Grade:"),
                           choices = names(grades_choices))
        )
        
      }
    )
    
  })
  
  
  ### fig from kids grades weighted metrics
  output$fig_1 <- renderPlot({
    
    ### getting dataset to use
    selected_data <- metric_2_choices[[input$metric_2]]
    
    ### just to make sure key matches
    selected_data$GEOID <- as.character(selected_data$GEOID)
    hunterdon_towns_geom$GEOID <- as.character(hunterdon_towns_geom$GEOID)
    
    ### start off with 0 kids going to go through each grade
    ### organized like this just to keep track of numbers (K, 1-5, 6-8, 9-12)
    kids_grades <- c(0,
                     0,0,0,0,0,
                     0,0,0,
                     0,0,0,0)
    
    ### Adding 1 to grade if a kid is going into that grade or younger (will eventually get there)
    for(kid_n in 1:input$kids) {
      for(grade in 0:12) {
        
        ### if grade >= the grade the kid is going into
        if( grade >= grades_choices[[ input[[paste0("kid_", kid_n, "_grade")]] ]] ) {
          kids_grades[grade+1] <- kids_grades[grade+1] + 1
        }
        
      }
    }
    
    
    ### getting average based off grade chosen
    ### weight by how many kids will go through each grade
    ### 2 applies the * by column
    ### then divide by sum of weights (where there aren't NAs)
    selected_data$Average <- 
      rowSums(sweep(as.matrix(selected_data %>% select(kindergarten:twelfth)),
                    2, kids_grades, "*"), 
                        na.rm = TRUE) / 
      rowSums(sweep(as.matrix(!is.na(selected_data %>% select(kindergarten:twelfth))),
                    2, kids_grades, "*"))
                               
    ### joining to geom dataset
    metric_geom <- hunterdon_towns_geom %>%
      left_join(selected_data %>% select(GEOID, Average),
                join_by(GEOID))
    
    ### base plot
    plot <- ggplot(metric_geom) +
            geom_sf(aes(fill = Average)) +
            theme_void() +
            theme(plot.title = element_text(size = 20),
                  plot.subtitle = element_text(size = 14),
                  plot.caption = element_text(size = 12)) +
            geom_text_repel(aes(geometry = geometry, label = NAME),
                            seed = 111, stat = "sf_coordinates",
                            size = 4, fontface = "bold",
                            force = 0.5)
    
    
    ### changing if red->green or green->red, also no scientific notation
    if(input$metric_2 %in% c("Incidents", "Student-Teacher Ratio",
                           "School Size", "Grade Size")) {
      plot <- plot + 
          scale_fill_gradient2(low = "green", mid = "white", high = "red",
                               midpoint = mean(metric_geom$Average, na.rm = TRUE),
                               labels = scales::label_comma(),
                               guide = guide_colorbar(
                                 barheight = 10,
                                 barwidth = 2))
    } else {
      plot <- plot + 
        scale_fill_gradient2(low = "red", mid = "white", high = "green",
                             midpoint = mean(metric_geom$Average, na.rm = TRUE),
                             labels = scales::label_comma(),
                             guide = guide_colorbar(
                               barheight = 10,
                               barwidth = 2))
    }
    
    
    ### adding needed titles, subtitles, and captions based on metric
    if(input$metric_2 == "Incidents") {
      plot <- plot +
        labs(title = "2024-25 Incidents Reported Per 100 Students",
             subtitle = "Incidents of Violence, Weapons, Vandalism, Substances, or Bullying",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "ELA Testing Performance") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Meeting Federal ELA Proficiency Standards",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)
                        NOTE: No data available for Patrick McGaheran School (K-2nd for 
                              Clinton Twp). Average taken on available data.")
      
    } else if(input$metric_2 == "Math Testing Performance") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Meeting Federal Math Proficiency Standards",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)
                        NOTE: No data available for Patrick McGaheran School (K-2nd for 
                              Clinton Twp). Average taken on available data.")
      
    } else if(input$metric_2 == "Student-Teacher Ratio") {
      plot <- plot +
        labs(title = "2024-25 Students Per 1 Teacher",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "Per Pupil Expenditures") {
      plot <- plot +
        labs(title = "2024-25 School Expenditures (in $) Per Student",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "Avg Teacher Experience") {
      plot <- plot +
        labs(title = "2024-25 Average Years of Experience for Teachers",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "Teacher Advanced Degree %") {
      plot <- plot +
        labs(title = "2024-25 Percent of Teachers with a Masters or Better Degree",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "Mental Health Support") {
      plot <- plot +
        labs(title = "2024-25 Mental Health Support Staff Per 100 Students",
             subtitle = "Staff number counts counselors, psychologists, and social workers",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "School Size") {
      plot <- plot +
        labs(title = "2024-25 Average Total Enrollment at Schools",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    }  else if(input$metric_2 == "Students w/ Disability") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students with a Disability",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    } else if(input$metric_2 == "Speaking Non-English At Home") {
      plot <- plot +
        labs(title = "2024-25 Percent of Students Speaking a Non-English Language at Home",
             subtitle = "",
             caption = "SOURCE: NJ DOE (2024-25 School Performance Reports)")
      
    }
    
    
    plot
    
  })

  

}


# Run the App ------------------------------------------------------------------------------------

shinyApp(ui = ui, server = server)
