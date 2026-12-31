# Telco Customer Churn Analysis

An end-to-end analysis of 7,043 telecom customers using **Python, PostgreSQL and Power BI** to find who is leaving, what it costs and where to act.

## Business Problem
26.54% of customers have churned. The business needs to know which segments are most at risk and which retention actions to try first.

## Objectives
- Measure the churn rate and lost monthly revenue
- Compare churn across contract, tenure, services and payment method
- Identify high-risk active customers
- Recommend retention actions

## Tools
| Tool | Used for |
|---|---|
| Python (Pandas, Matplotlib) | Cleaning and exploratory analysis |
| PostgreSQL | 25 business questions (aggregations, subqueries, window functions) |
| Power BI (DAX) | Interactive dashboard |

## Process
1. Converted `TotalCharges` to numeric and created tenure groups.
2. Performed univariate, bivariate and multivariate analysis.
3. Answered business questions in SQL.
4. Built a one-page dashboard with KPIs, charts and slicers.

## Key KPIs
| KPI | Value |
|---|---|
| Total customers | 7,043 |
| Churned customers | 1,869 |
| Churn rate | 26.54% |
| Lost monthly revenue | 139,130.85 |
| Average monthly charges | 64.76 |
| Average tenure | 32.37 months |

## Key Findings
- **Contract:** month-to-month customers churn at 42.71%, against 11.27% (one year) and 2.83% (two year).
- **Tenure:** churn is 47.44% in the first 12 months and 9.51% after 48 months.
- **Internet service:** Fiber optic churns at 41.89%, DSL at 18.96% and no internet at 7.40%.
- **Add-ons:** Fiber optic churn is 55.01% without online security and tech support, and 14.17% with both.
- **Payment:** Electronic check users churn at 45.29%.
- **Senior citizens:** 41.68% churn, against 23.61% for others.
- **Highest-risk segment:** month-to-month Fiber optic customers (54.61%).

## Recommendations
1. Offer one-year plans to month-to-month customers in their first year.
2. Bundle online security and tech support with Fiber optic plans.
3. Encourage Electronic check users to switch to automatic payments.
4. Add onboarding check-ins for new customers.

## Limitations
The findings show associations, not proven causes. The high-risk list is rule-based, not a predictive model.


## Author
**Kunal Arya**, Aspiring Data Analyst
