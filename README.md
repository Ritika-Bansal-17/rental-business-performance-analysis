# Rental Business Performance Analysis | SQL & Python

## Project Overview

An end-to-end business analytics project focused on evaluating rental business performance using SQL and Python (Pandas). The analysis explores rental trends, payment performance, acquisition-channel effectiveness and customer cohort behaviour to identify patterns and generate business insights.

## Business Objectives

- Analyse monthly rental trends and identify changes in rental activity.
- Evaluate payment success rates and payment performance.
- Compare acquisition channels based on payment outcomes.
- Examine customer cohorts based on signup month.
- Validate data quality and ensure consistency across SQL and Python analysis.

## Dataset Overview

The project dataset contains the following records:

| Dataset | Records |
|---|---:|
| Customers | 500 |
| Rentals | 660 |
| Payments | 2,155 |

*Note: Figures represent the records analysed in the project dataset, not verified live company data.*

## Tools & Technologies

- **SQL:** Data extraction, querying, aggregations and analytical calculations.
- **Python:** Data analysis and validation.
- **Pandas:** Data manipulation and analysis.
- **Jupyter Notebook:** Python-based analysis and documentation.

## Analysis Performed

### 1. Rental Performance Analysis
- Analysed monthly rental activity and rental start trends.
- Identified changes in rental volumes over time.
- Examined patterns in rental performance.

### 2. Payment Performance Analysis
- Evaluated payment success and failure patterns.
- Compared payment success rates across five acquisition channels.
- Examined payment performance to identify differences across channels.

### 3. Customer Cohort Analysis
- Grouped customers into cohorts based on their signup month.
- Evaluated rental closure performance within a three-month window.
- Compared performance across different signup cohorts.

### 4. Data Quality & Validation
- Performed three payment data-quality checks.
- Cross-validated monthly SQL outputs against Python analysis across 11 months.
- Identified zero exceptions in the tested payment records.

## Key Findings

- Rental starts increased by **114% month-on-month** during the analysed period.
- Payment success rates across five acquisition channels ranged from **87.9% to 91.1%**.
- Customer cohort analysis revealed differences in rental closure performance across signup months.
- SQL and Python outputs were cross-validated, with zero exceptions identified in the three payment data-quality checks.

## Project Structure

```text
rental-business-performance-analysis/
│
├── README.md
├── sql/
│   └── rental_analysis.sql
│
├── python/
│   └── rental_analysis.ipynb
│
└── requirements.txt
```

## Skills Demonstrated

SQL | Python | Pandas | Data Cleaning | Exploratory Data Analysis | Business Analytics | Cohort Analysis | Trend Analysis | Data Validation

## Note

This is an independent portfolio project based on the supplied project dataset. The findings represent the results of the analysis and should not be interpreted as actual reported business performance.

