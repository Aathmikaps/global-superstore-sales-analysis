# Data Science Internship Portfolio — Skill Nexis

This repository documents my work and practical assignments completed during my **4-week Data Science with Python Internship at Skill Nexis**. It includes projects and exercises from Weeks 1, 2, and 3.

## Week 1 — Global Superstore Sales Analysis (Excel)

### Overview
Analyzed the Global Superstore dataset using Microsoft Excel to understand sales performance across product categories, years, regions, and customer segments.

### Objectives
- Analyze total revenue.
- Compare sales across product categories.
- Identify yearly sales trends.
- Analyze revenue across customer segments.
- Present findings through an interactive Excel dashboard.

### Tools and techniques
- Microsoft Excel
- PivotTables and PivotCharts
- Excel formulas, including SUM, YEAR, AVERAGE, MEDIAN, and MODE.SNGL
- Data preparation and conditional formatting

### Key analysis
- Overall revenue
- Category-wise revenue
- Yearly sales trends from 2012 to 2015
- Customer segment comparisons

### Dataset note
The supplied Week 1 dataset does not contain a Department field. Customer segment analysis was used as an available alternative dimension; it is not presented as department-wise analysis.

### Week 1 files
- `Global_Superstore_Analysis.xlsx` — Excel workbook containing the analysis, PivotTables, and dashboard.
- `Raw Data.xlsx` — source data workbook.
- `dashboard-preview.png` — dashboard preview.

---

## Week 2 — SQL and Python (Pandas) Sales Analysis

### Overview
Practiced SQL querying and Python data analysis using a separate **200-row sales practice dataset**. The Week 2 practice dataset contains order, customer, date, category, product, quantity, price, and region fields. It is separate from the Global Superstore dataset used in Week 1.

### SQL topics practiced
- Retrieving and filtering records with `SELECT`, `WHERE`, and `LIMIT`
- Sorting results with `ORDER BY`
- Aggregate functions: `SUM`, `AVG`, and `COUNT`
- Grouping and filtering grouped results with `GROUP BY` and `HAVING`
- JOIN syntax practice using a customer list derived from the sales table
- Subqueries
- Conditional classification using `CASE`
- Customer spending, average values, category revenue, and product revenue summaries

**JOIN exercise note:** The customer table used for the JOIN practice was derived from distinct customer names in the same sales table. This was useful for practicing JOIN syntax, but it does not represent a join between two independently sourced business tables.

### Python and Pandas topics practiced
- Loading and inspecting tabular data with Pandas
- Checking missing values and duplicate rows
- Grouping records by category and calculating total revenue
- Sorting by multiple columns
- Selecting numerical columns
- Creating and interpreting a correlation matrix

### Week 2 files
- `Week_2_SQL_Analysis.sql` — SQL practice queries.
- `Week_2_Pandas_Analysis.ipynb` — Jupyter Notebook containing the Pandas exercises.

### Tools used
- MySQL and MySQL Workbench
- Python 3
- Pandas
- Jupyter Notebook
- Microsoft Excel
- GitHub

---

## Week 3 — Python and Data Wrangling

### Overview
Practiced Python fundamentals and used Pandas to clean and manipulate the supplied exercise dataset. Explored basic data visualization with Matplotlib and Seaborn.

### Topics practiced
- Python data structures: lists, tuples, dictionaries, and sets
- Defining and calling Python functions
- Writing a reusable data-cleaning function
- Loading and inspecting CSV data with Pandas
- Identifying and removing duplicate records
- Converting date values and handling invalid or missing dates
- Handling missing calorie values using the column median
- Filtering rows based on a condition
- Creating a derived `Calories_per_Minute` column
- Merging DataFrames
- Creating scatter plots, histograms, and box plots with Matplotlib and Seaborn

### Data-cleaning summary
- Started with 32 records and 5 columns.
- Removed 1 duplicate record, leaving 31 records.
- Filled 2 missing values in `Calories` using the median.
- Converted the `Date` column to datetime; 2 unresolved date values remain missing because valid dates were not available.
- Created the derived `Calories_per_Minute` column.
- Retained the unusual 450-minute duration record rather than removing it without evidence that it was invalid.

### Week 3 files
- `Week_3/Week_3_Python_Data_Wrangling.ipynb` — notebook containing the Python, Pandas, and visualization exercises.
- `Week_3/Week_3_Cleaned_Dataset.csv` — cleaned dataset exported from the notebook.

---

## Repository structure

```text
global-superstore-sales-analysis/
├── Global_Superstore_Analysis.xlsx
├── Raw Data.xlsx
├── dashboard-preview.png
├── Week_2_SQL_Analysis.sql
├── Week_2_Pandas_Analysis.ipynb
├── Week_3/
│   ├── Week_3_Python_Data_Wrangling.ipynb
│   └── Week_3_Cleaned_Dataset.csv
└── README.md
```

## Learning outcomes so far
- Practiced data preparation, summarization, and dashboard creation in Excel.
- Applied SQL filtering, aggregation, grouping, joins, subqueries, and conditional expressions.
- Used Pandas to inspect, clean-check, group, sort, and explore numerical relationships in a sales dataset.
- Applied Python data structures, functions, and reusable scripting to a dataset.
- Cleaned and transformed data, handled missing and duplicate values, merged DataFrames, and created visualizations.
- Organized practical work and documentation in a GitHub repository.

---

**Internship:** Skill Nexis — Data Science with Python  
**Duration:** 4 weeks  
**Status:** Ongoing
