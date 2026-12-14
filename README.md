# sta220-dashboard_hunterdon
A dashboard for parents considering a move to Hunterdon County, looking at the towns with the best schools for their children.  

**Published dashboard**: https://sullyvan23.shinyapps.io/STA220_Dashboard_Project/


# Data Sources:
Note all files listed are in the data folder.

**2024-25 School Performance Reports**  
https://www.nj.gov/education/spr/download/  
**Data Collected**: `Database_SchoolLayout.xlsx`, `school_incidents_24_25.csv`, `hunterdon_math_performance_24_25.csv`, `hunterdon_ela_performance_24_25.csv`, `enrollment_24_25.csv`, `hunterdon_teacher_exp_24_25.csv`, `hunterdon_teacher_edu_24_25.csv`, `hunterdon_staff_counts_24_25.csv`,`hunterdon_disability_24_25.csv`, `hunterdon_language_24_25.csv`, `hunterdon_graduation_24_25.csv`, `hunterdon_grad_ready_24_25.csv`, `school_sat_24_25.csv`
- Select 2024-25 for school year
- Click "School" in the "Performance Reports Database - Excel" row of the table to download the workbook
- Delete rows above column names of selected spreadsheets
- Make all column names lower case and replace any spaces with underscores
- Any dataset starting with "hunterdon" was filtered to only Hunterdon County schools manually for any large spreadsheets to limit file sizes in GitHub
- Convert to .csv

**2025 Hunterdon County Manual**  
https://www.co.hunterdon.nj.us/DocumentCenter/View/16718/2025-Hunterdon-County-Manual  
**Data Collected**: `town_schools_by_grade.csv`, `hunterdon_school_feeding.csv`
- Went to page 34 to see what schools students from each Hunterdon town go to
- Manually created both datasets based on that, the town names and codes came from the town geography datasets

**2024-25 School Per-Pupil Expenditures**  
https://www.nj.gov/education/spr/newlanding.shtml?county=19&district=2220&school=060&schoolname=Holland%20Township%20Elementary%20School&schoolYear=202425&viewType=school&rptType_s=8&s_hyperlink=1,2,3,4,5,7,8,9,10,11&s_submenu=4:1%7C2%7C3%7C4%7C5,5:13%7C15,7:20%7C21%7C22%7C23,8:24,10:26%7C27&countyname=Hunterdon&districtname=Holland%20Township%20School%20District&address1=710%20Milford%20%20Warren%20Glen%20Road&city=Milford&state=NJ&zipcode=08848&s_hs_flag=N&d_hs_flag=N&s_website=www.hollandschool.org&s_principalname=Mrs.%20Susan%20Wardell&s_principalemail=sward%40hollandschool.org&s_schoolphone=908-995-2401&facebook=https%3A%2F%2Ffacebook.com%2Fhollandschool&twitter=  
**Data Collected**: `hunterdon_school_expenditures_24_25.csv`
- Go down to "Per-Pupil Expenditures" on the left side menu
- Click on the "download all school-level summaries by district" link
- Made all column names lower case and replaced spaces with underscores
- Filtered to only Hunterdon County schools to limit file sizes in GitHub

**2020 United States Census Bureau. B25077: Median Housing Unit Value**  
https://data.census.gov/table/ACSDT5Y2024.B25077?q=B25077&g=050XX00US34019$0600000&moe=false&tp=true&tableFilters=ag-Grid-AutoColumn~(Margin+of+Errorundefined)  
**Data Collected**: `median_house_value.xlsx`, `median_house_value.csv`
- Click download
- Used substitutes and lookups that can be seen in `median_house_value.xlsx` to make into table that can be converted into .csv


# Public Use Links
https://www.nj.gov/education/spr/resources/doc/SPR_ReferenceGuide.pdf  
https://www.census.gov/about/policies/citation.html


# What Is In Each Folder?

- `data`: Dataset files used in analysis
- `scripts`: All R scripts used to manipulate data as needed
- `output`: Any output from scripts, nothing in that file is used
- `app`: Script for RShiny app and dataset files needed for app in `app/data`
  

# How to Run:

- Open RStudio
- Open `sta220-dashboard_hunterdon.Rproj`
- Run all files in the scripts folder in order (`scripts/01_import.R` to `scripts/04_by_grade_data.R`)
- Run `app/app.R` in the app folder


# What Does Each Script Do?

- `scripts/01_import.R`: Imports all data and does basic filtering such as only to Hunterdon schools or only the 2024-25 school year
- `scripts/02_cleaning.R`: More complex cleaning such converting columns into numeric data, creating new columns and variables, and creating new datasets
- `scripts/03_map.R`: Downloads geometry datasets for Hunterdon County towns for main plots on the dashboard
- `scripts/04_by_grade_data.R`: Uses a function to convert metrics used into datasets that show the metric for every grade based on the schools a student from that town would attend. Also moves all data needed for the app script into the app folder.
- `app/app.R`: Code behind the dashboard


# Who Made It, And When Was It Last Updated?
Shane Sullivan, The College of New Jersey Class of 2027  
Last Updated: December 11th, 2026
