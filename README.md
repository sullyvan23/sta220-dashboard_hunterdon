# sta220-dashboard_hunterdon
A dashboard looking at the best places to live in Hunterdon County if you have children.


# Data Sources:

https://www.nj.gov/education/spr/download/
- Select 2024-25 for school year
- Click "School" in the "Performance Reports Database - Excel" row of the table to download the workbook
- Delete rows above column names of selected spreadsheets
- Make all column names lower case and replace any spaces with underscores
- Any data starting with "hunterdon" was filtered to only Hunterdon County schools manually for any large spreadsheets to limit file sizes in GitHub
- Convert to .csv
- PUT DATASET NAMES

https://www.co.hunterdon.nj.us/DocumentCenter/View/16718/2025-Hunterdon-County-Manual
- Went to page 34 to see what schools students from each Hunterdon town go to
- Created town_schools_by_grade.csv and hunterdon_school_feeding.csv based on that, and town names / codes from the town geography datasets

https://www.nj.gov/education/spr/newlanding.shtml?county=19&district=2220&school=060&schoolname=Holland%20Township%20Elementary%20School&schoolYear=202425&viewType=school&rptType_s=8&s_hyperlink=1,2,3,4,5,7,8,9,10,11&s_submenu=4:1%7C2%7C3%7C4%7C5,5:13%7C15,7:20%7C21%7C22%7C23,8:24,10:26%7C27&countyname=Hunterdon&districtname=Holland%20Township%20School%20District&address1=710%20Milford%20%20Warren%20Glen%20Road&city=Milford&state=NJ&zipcode=08848&s_hs_flag=N&d_hs_flag=N&s_website=www.hollandschool.org&s_principalname=Mrs.%20Susan%20Wardell&s_principalemail=sward%40hollandschool.org&s_schoolphone=908-995-2401&facebook=https%3A%2F%2Ffacebook.com%2Fhollandschool&twitter=
- Go down to "Per-Pupil Expenditures" on the left side menu
- Click on the "download all school-level summaries by district" link
- Made all column names lower case and replaced spaces with underscores
- Filtered to only Hunterdon County schools to limit file sizes in GitHub
- PUT DATASET NAMES


OTHER LINKS IN CASE DATA USED
https://www.nj.gov/education/budget/ufb/2627/index.shtml
https://njdot.aashtowaresafety.net/njdot-crash-data-portal#/
https://www.nj.gov/education/spr/download/
https://njsp.njoag.gov/crime-reports/
https://www.co.hunterdon.nj.us/DocumentCenter/View/16718/2025-Hunterdon-County-Manual
https://www.nj.gov/education/spr/newlanding.shtml?county=19&district=2220&school=060&schoolname=Holland%20Township%20Elementary%20School&schoolYear=202425&viewType=school&rptType_s=8&s_hyperlink=1,2,3,4,5,7,8,9,10,11&s_submenu=4:1%7C2%7C3%7C4%7C5,5:13%7C15,7:20%7C21%7C22%7C23,8:24,10:26%7C27&countyname=Hunterdon&districtname=Holland%20Township%20School%20District&address1=710%20Milford%20%20Warren%20Glen%20Road&city=Milford&state=NJ&zipcode=08848&s_hs_flag=N&d_hs_flag=N&s_website=www.hollandschool.org&s_principalname=Mrs.%20Susan%20Wardell&s_principalemail=sward%40hollandschool.org&s_schoolphone=908-995-2401&facebook=https%3A%2F%2Ffacebook.com%2Fhollandschool&twitter=

https://www.nj.gov/education/doedata/SecurityPrivacy.pdf
