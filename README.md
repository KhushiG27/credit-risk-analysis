# Credit Risk Analysis

A data analysis project exploring credit risk patterns across 32,000+ loan records to understand what drives loan defaults and how banks can better assess customer risk.

## What This Project Is About
I wanted to work on a real finance problem, so I picked credit risk — specifically trying to answer: *what makes a customer likely to default on a loan?* This project walks through the full analysis from raw data to actionable findings.

## Tools Used
| Tool | What I Used It For |
|---|---|
| Python (Google Colab) | Data cleaning, EDA, visualization |
| Pandas | Data manipulation |
| Matplotlib & Seaborn | Charts and plots |
| SQLite | Business questions via SQL queries |
| Power BI | Interactive dashboard (3 pages: Overview, Risk Analysis, Loan Performance) |

## Dataset
- **Source:** Credit Risk Dataset (Kaggle)
- **Size:** 32,574 rows, 12 columns
- **Key fields:** Age, Income, Home Ownership, Employment Length, Loan Grade, Loan Amount, Interest Rate, Default Status

## What I Did

### Data Cleaning
- Filled missing values in interest rate and employment length using median
- Removed rows with unrealistic ages and employment lengths (clear data entry errors)
- Encoded Y/N columns to 1/0 for analysis

### Exploratory Data Analysis
- Looked at default rates across loan grades, home ownership types, and loan purposes
- Plotted income and loan amount distributions
- Built a correlation heatmap to find relationships between numerical features
- Analyzed how interest rate and debt-to-income ratio relate to default risk

### SQL Analysis
I wrote 10 SQL queries to answer specific business questions:
1. Which loan grades have the highest default rates?
2. Do high income earners default less?
3. Which loan purpose has the worst repayment rate?
4. How does debt-to-income ratio affect defaults?
5. What is the average interest rate for defaulted vs non-defaulted loans?
6. How does home ownership affect default risk?
7. Which employment length group defaults the most?
8. Do top 10% income earners default less than the rest?
9. Does a previous default history predict future defaults?
10. What does each loan grade look like in terms of amount, rate and default?

## Key Findings
- Grade G loans default at the highest rate — the risk clearly isn't being priced in enough
- Customers with debt-to-income above 40% are significantly more likely to default
- Renters default more consistently than mortgage holders across all income levels
- Previous default history is one of the strongest predictors of future default
- Medical and venture loans show the worst repayment rates by loan purpose

## Dashboard
Built an interactive Power BI dashboard with 3 pages:
- **Overview** — Total loans, default rate, avg interest rate, default by loan grade and home ownership
- **Risk Analysis** — Default patterns by age, loan intent, and employment length
- **Loan Performance** — Avg loan amount and interest rate by grade, loan intent distribution

## Author
**Khushi Gupta** — Aspiring Data Analyst
