# 🚛 Logistics & Fleet Operations SQL Analysis

## 📌 Project Overview
An exploratory and operational SQL data analysis project built in **PostgreSQL** to evaluate fleet readiness, workforce retention, and shipment schedule performance across a trucking and logistics network. 

This project demonstrates end-to-end database schema design and analytical querying—turning raw logistics records into actionable operational KPIs.

---

# 🚛 Logistics & Fleet Operations SQL Analysis

An exploratory SQL analysis of a trucking and logistics database built in **PostgreSQL** to evaluate driver retention, fleet readiness, and on-time delivery performance.

## 🛠️ Tech Stack
* **Database:** PostgreSQL
* **Tools:** VS Code (SQLTools), pgAdmin 4, Git/GitHub

## 📂 Repository Structure
* [`create_tables.sql`](./create_tables.sql) — Database schema setup across 11 relational tables.
* [`drivers_table_analysis.sql`](./drivers_table_analysis.sql) — Workforce headcount, retention rates, year-over-year hiring trends, and average tenure.
* [`trucks_table_analysis.sql`](./trucks_table_analysis.sql) — Fleet availability by terminal, age brackets, and manufacturer market share.
* [`delivery_events_table_analysis.sql`](./delivery_events_table_analysis.sql) — Pickup vs. delivery on-time rates, delay hotspots, and facility efficiency rankings.

## 🔍 Key SQL Techniques Used
* **Window Functions:** `LAG()`, `RANK()`, and `SUM() OVER ()`
* **Conditional Aggregation:** `COUNT(*) FILTER (WHERE ...)`
* **CTEs & Date Functions:** `WITH`, `AGE()`, `COALESCE()`, and `EXTRACT()`


---

## 🚀 How to Reproduce This Project
1. **Create the Schema:** Execute [`create_tables.sql`](./create_tables.sql) in PostgreSQL to create the tables and foreign key relationships. (As a first step create the tables using the code in create_tables.sql and then import the csv files using the below steps)
2. **Load the Data:** Import the corresponding logistics CSV files into your PostgreSQL database. (Can be done in sql with code or in pgAdmin4 menu driven)
3. **Run the Analyses:** Execute `drivers_table_analysis.sql`, `trucks_table_analysis.sql`, and `delivery_events_table_analysis.sql` in VS Code or pgAdmin 4 to generate the summary tables. (Note: Each sets code must be executed alone. I have seperated each sets of codes with a comment about the following code)


There are other tables as csv in the data folder too. I'm saving the analysis for another day perhaps. 
Thank You!
