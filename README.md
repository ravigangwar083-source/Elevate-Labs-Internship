# Restaurant Sales and Customer Analysis Using SQL

## Elevate Labs – Data Analyst Internship | Task 3

### 📌 Project Overview

This project focuses on analyzing restaurant billing and customer group data using MySQL. The objective is to extract meaningful business insights from a relational database while demonstrating SQL querying, data aggregation, table relationships, views, indexing, and query optimization.

### 🎯 Objectives

- Extract and analyze structured data using SQL.
- Perform data filtering, sorting, and grouping.
- Analyze restaurant revenue and customer spending patterns.
- Combine multiple tables using SQL joins.
- Perform advanced analysis using subqueries.
- Create reusable views for business reporting.
- Implement indexes and examine query execution plans.

### 🛠️ Tools & Technologies

- MySQL 8.0
- MySQL Workbench
- SQL
- GitHub

### 📊 Dataset Information

The project uses the Restaurant Tips Dataset, converted into a relational SQL database for analytical purposes.

**Original Dataset Source:**  
[Plotly Express – Tips Dataset](https://plotly.com/python-api-reference/generated/plotly.express.data.html)

**Database Name:** `restaurant_analysis`

| Table Name | Records | Description |
|---|---:|---|
| restaurant_bills | 244 | Bill amounts, tips, and party sizes |
| guest_profiles | 4 | Guest profile categories |
| meal_times | 2 | Lunch and dinner categories |
| weekdays | 7 | Days of the week |
| **Total** | **257** | |

### 🗃️ Database Relationships

The database consists of four interconnected tables. The `restaurant_bills` table contains foreign keys connecting it to the other three tables.

- `day_id` → weekdays
- `meal_id` → meal_times
- `profile_id` → guest_profiles

### 💻 SQL Concepts Implemented

| SQL Concept | Implementation |
|---|---|
| SELECT | Data extraction |
| WHERE | Conditional filtering |
| ORDER BY | Data sorting |
| GROUP BY | Group-wise analysis |
| HAVING | Filtering aggregated results |
| Aggregate Functions | SUM, AVG, COUNT, MAX, MIN |
| INNER JOIN | Retrieving matching records |
| LEFT JOIN | Including unmatched left-table records |
| RIGHT JOIN | Including unmatched right-table records |
| Subqueries | Nested queries for advanced filtering |
| Views | Reusable analytical queries |
| Indexes | Optimizing data retrieval |
| EXPLAIN | Examining query execution plans |

### 📈 Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Recorded Bills | 244 |
| Total Recorded Revenue | $4,827.77 |
| Average Bill Amount | $19.79 |
| Highest Bill Amount | $50.81 |
| Lowest Bill Amount | $3.07 |
| Average Tip | $3.00 |
| Most Common Party Size | 2 People |
| Highest Revenue Day | Saturday |

### 🔍 Key Business Insights

- Saturday generated the highest recorded revenue of $1,778.40.
- Sunday recorded the highest average bill amount of $21.41.
- Customer groups consisting of two people accounted for 156 out of 244 bills, approximately 63.93% of recorded transactions.
- Friday had the lowest recorded revenue among days with available transactions.
- Monday, Tuesday, and Wednesday had no recorded transactions in the dataset.
- Revenue and customer group analysis can support restaurant seating, staffing, and operational planning.

### 👁️ Views Created

**1. restaurant_bill_details**

Combines restaurant billing information with weekday names for simplified analysis.

**2. daily_revenue_analysis**

Provides day-wise total bills, total revenue, and average bill amounts.

### ⚡ Query Optimization

An index named `idx_total_bill` was created on the `total_bill` column.

The EXPLAIN statement was used to examine query execution plans before and after creating the index.

Since the dataset is relatively small, substantial execution-time improvements may not be observable. However, this implementation demonstrates the principles of index-based query optimization.

### 📁 Repository Structure

- Dataset/ — Relational SQL dataset
- Screenshots/ — SQL query output screenshots
- Restaurant_SQL_Analysis_Corrected.sql — Complete SQL implementation
- README.md — Project documentation

### 🚀 How to Run This Project

1. Clone or download this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL server.
4. Open the SQL script.
5. Execute the database setup in a fresh project database.
6. Run the analytical queries individually.
7. Explore the query results, views, indexes, and execution plans.

### 📚 Learning Outcomes

Through this project, I gained practical experience in:

- Relational database management
- SQL-based exploratory data analysis
- Data aggregation and transformation
- Working with multiple related tables
- Writing nested SQL queries
- Creating reusable SQL views
- Understanding indexes and query optimization
- Extracting actionable business insights

### ✅ Conclusion

This project demonstrates how SQL can transform structured restaurant data into meaningful business insights. It covers all the required concepts of Task 3 and strengthens practical skills in database querying, analytical thinking, and business reporting.

### 👨‍💻 Author

**Ravi Kumar**

MCA – Artificial Intelligence & Machine Learning  
Invertis University, Bareilly

Aspiring Data Analyst | SQL | Python | Power BI | Excel

**GitHub:** [ravigangwar083-source](https://github.com/ravigangwar083-source)

**LinkedIn:** [Ravi Kumar](https://www.linkedin.com/in/ravi-kumar-b32a63291/)

---

*Completed as part of the Elevate Labs Data Analyst Internship – Task 3: SQL for Data Analysis.*
