📡 Telecom Customer Churn Analysis Dashboard

An end-to-end Customer Churn Analytics project analyzing why telecom customers leave, identifying high-risk segments, and quantifying revenue loss — built using 
Power BI, DAX, and MySQL.


📌 Project Overview :

Customer churn is one of the most critical challenges in the telecom industry. Acquiring a new customer costs **5x more** than retaining an existing one. 
This project analyzes **7,043 customer records** to uncover churn patterns across contracts, internet services, demographics, and payment methods — enabling telecom businesses to take proactive retention actions.


🎯 Objectives :

- Calculate overall churn rate and identify high-risk customer segments
- Analyze churn by contract type, internet service, and payment method
- Understand the impact of demographics (gender, senior citizens) on churn
- Quantify monthly and total revenue lost due to churn
- Identify at-risk active customers before they leave
- Build 15 SQL queries mapping to every KPI and visual in the dashboard
- 

📊 Dataset Description :

**File:** `Telco-Customer-Churn.csv`
**Records:** 7,043 rows × 21 columns
**Source:** IBM Telco Customer Churn Dataset

Columns :-

| Column | Description |
|--------|-------------|
| `customerID` | Unique customer identifier |
| `gender` | Customer gender (Male / Female) |
| `SeniorCitizen` | Whether the customer is a senior citizen (1 = Yes, 0 = No) |
| `Partner` | Whether the customer has a partner (Yes / No) |
| `Dependents` | Whether the customer has dependents (Yes / No) |
| `tenure` | Number of months the customer has been with the company |
| `PhoneService` | Whether the customer has phone service (Yes / No) |
| `MultipleLines` | Whether the customer has multiple lines |
| `InternetService` | Type of internet service (DSL / Fiber optic / No) |
| `OnlineSecurity` | Whether the customer has online security add-on |
| `OnlineBackup` | Whether the customer has online backup add-on |
| `DeviceProtection` | Whether the customer has device protection |
| `TechSupport` | Whether the customer has tech support |
| `StreamingTV` | Whether the customer streams TV |
| `StreamingMovies` | Whether the customer streams movies |
| `Contract` | Contract type (Month-to-month / One year / Two year) |
| `PaperlessBilling` | Whether the customer uses paperless billing |
| `PaymentMethod` | Payment method used by customer |
| `MonthlyCharges` | Monthly charge amount |
| `TotalCharges` | Total charges over tenure |
| `Churn` | Whether the customer churned (Yes / No) |


🛠️ Tools & Technologies :

| Tool | Usage |
|------|-------|
| **Power BI** | Interactive dashboard & data visualization |
| **DAX** | Calculated measures (Churn Rate %, Revenue Lost, KPI cards) |
| **Power Query** | Data transformation & cleaning |
| **MySQL** | 15 KPI queries covering all dashboard visuals |
| **Excel/CSV** | Source dataset |

📌 Customer Churn Analysis Dashboard Screenshot :

<img width="1413" height="792" alt="Customer churn analysis" src="https://github.com/user-attachments/assets/1f8ed3b3-2596-4167-8286-8b04ed100ffb" />


📌 Non-Churn Customer Analysis Dashboard Screenshot :

<img width="1406" height="792" alt="Not churn customer analysis" src="https://github.com/user-attachments/assets/32b6d17c-2f8b-41cc-a5bc-eed4e7b0d5f1" />

📌 Customer Analysis Dashboard Screenshot :

<img width="1407" height="801" alt="Customer analysis" src="https://github.com/user-attachments/assets/fe66cd49-8fd1-48f2-bdb9-8180a9dc0df5" />



📈 Key KPIs & Metrics :

| KPI | Value |
|-----|-------|
| 📦 Total Customers | 7,043 |
| ❌ Churned Customers | 1,869 |
| ✅ Active Customers | 5,174 |
| 📉 Overall Churn Rate | **26.54%** |
| 💸 Monthly Revenue Lost | $1,39,130.85 |
| 💰 Total Revenue Lost | $28,62,926.90 |
| 💵 Avg Monthly Charges (Churned) | $74.44 |
| 💵 Avg Monthly Charges (Active) | $61.27 |


🔍 Key Insights :

📋 Churn by Contract Type :-

| Contract | Churn Rate |
|----------|-----------|
| Month-to-month | **42.71%** ⚠️ Highest Risk |
| One year | 11.27% |
| Two year | 2.83% ✅ Most Loyal |

🌐 Churn by Internet Service :-

| Internet Service | Churn Rate |
|-----------------|-----------|
| Fiber Optic | **41.89%** ⚠️ Highest Risk |
| DSL | 18.96% |
| No Internet | 7.40% ✅ Lowest Risk |

👴 Churn by Senior Citizen :-

| Customer Type | Churn Rate |
|--------------|-----------|
| Senior Citizens | **41.68%** ⚠️ High Risk |
| Non-Senior Citizens | 23.61% |

💳 Payment Method Distribution :-

| Payment Method | Customers |
|---------------|----------|
| Electronic Check | 2,365 |
| Mailed Check | 1,612 |
| Bank Transfer (Auto) | 1,544 |
| Credit Card (Auto) | 1,522 |

💡 Business Insights :

- ⚠️ **Month-to-month** contract customers churn at 42.71% — highest risk group
- 🔥 **Fiber optic** internet users churn at 41.89% — likely due to high charges
- 👴 **Senior citizens** are 1.76x more likely to churn than non-senior customers
- 💸 Churned customers pay **$13 more/month** on average than active customers
- 🔒 **Two-year contract** customers are the most loyal with only 2.83% churn
- 📉 Company loses **$1,39,130 in monthly revenue** due to churn


🗄️ SQL Queries Overview :

15 SQL queries written covering all dashboard KPIs and visuals:

| # | Query | Type |
|---|-------|------|
| 1 | Total Customers vs Churned vs Active | Aggregate |
| 2 | Overall Churn Rate % | Calculated KPI |
| 3 | Churn Rate by Contract Type | GROUP BY |
| 4 | Churn Rate by Internet Service | GROUP BY |
| 5 | Avg Monthly & Total Charges — Churned vs Active | GROUP BY |
| 6 | Churn Rate by Payment Method | GROUP BY |
| 7 | Churn Rate by Gender | GROUP BY |
| 8 | Senior Citizen vs Non-Senior Churn Rate | CASE + GROUP BY |
| 9 | Churn Rate by Tenure Bucket | CASE + GROUP BY |
| 10 | Impact of Tech Support on Churn | GROUP BY |
| 11 | Impact of Online Security on Churn | GROUP BY |
| 12 | Total Revenue Lost Due to Churn | Aggregate |
| 13 | Running Total of Revenue Lost | CTE + Window Function |
| 14 | Top 10 High Value Churned Customers | ORDER BY + LIMIT |
| 15 | At-Risk Customers (Active + Month-to-Month + High Charges) | Correlated Subquery |


📂 Project Structure :

Telecom-Customer-Churn-Analysis/
│
├── Telco-Customer-Churn.csv              # Raw dataset (7,043 records)
├── Telecom_Churn_Analysis_Dashboard.pbix # Power BI dashboard file
├── telecom_churn_queries.sql             # 15 MySQL KPI queries
└── README.md                             # Project documentation


🚀 How to Run :

1. Clone or download this repository
2. Open `Telco-Customer-Churn.csv` to explore the raw dataset
3. Open `Telecom_Churn_Analysis_Dashboard.pbix` in [Power BI Desktop](https://powerbi.microsoft.com/desktop/)
4. Refresh the data source if prompted
5. Use **Contract, Internet Service, and Payment Method slicers** to explore churn patterns
6. Import `Telco-Customer-Churn.csv` into MySQL and run `telecom_churn_queries.sql`


👩‍💻 Author
A. Chandhana
B.Tech Computer Science (AI & ML) | Data Analyst Intern @ AI Variant
📧 [LinkedIn] : https://www.linkedin.com/in/arungolam-chandhana-71007a2bb/  | 🐙 [GitHub] : https://github.com/Chandhana1234


📜 License
This project is for educational and portfolio purposes only.
Dataset sourced from IBM Telco Customer Churn public dataset.
