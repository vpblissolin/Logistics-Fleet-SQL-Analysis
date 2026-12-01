# 🚛 Logistics & Fleet Operations SQL Analysis

## 📌 Project Overview
An exploratory and operational SQL data analysis project built in **PostgreSQL** to evaluate fleet readiness, workforce retention, and shipment schedule performance across a trucking and logistics network. 

This project demonstrates end-to-end database schema design and analytical querying—turning raw logistics records into actionable operational KPIs.

---

## 🗂️ Database Architecture & Setup
The database models an end-to-end freight and fleet operation across **11 relational tables**, linking drivers, trucks, trailers, customers, facilities, routes, loads, trips, fuel purchases, maintenance records, and delivery events.

* **Schema Setup Script:** [`create_tables.sql`](./create_tables.sql)
* **Database Engine:** PostgreSQL
* **Tools Used:** VS Code (SQLTools), pgAdmin 4, Git & GitHub

---

## 🔍 Analyses & Business Questions

### 1. Workforce Retention & Driver Analytics ([`drivers_table_analysis.sql`](./drivers_table_analysis.sql))
Evaluates driver workforce composition, hiring velocity, tenure, and experience distribution across terminals:
* **Workforce Status Breakdown:** Calculates total headcount, active vs. terminated driver counts, and overall active retention percentage.
* **Terminal Staffing Distribution:** Compares active and inactive driver counts across `home_terminal` locations to spot staffing imbalances.
* **Year-over-Year Hiring Trends:** Uses a Common Table Expression (`CTE`) and the `LAG()` window function to track annual hiring volume and year-over-year hiring changes.
* **Driver Tenure Analysis:** Measures average driver tenure in years using `AGE()` and `COALESCE(termination_date, CURRENT_DATE)` to compare active staff against former employees.
* **Experience Segmentation:** Groups drivers into 5-year experience tiers (`0-5 years` up to `21+ years`) and calculates each tier's share of the workforce using `SUM() OVER ()`.

---

### 2. Fleet Composition & Equipment Lifecycle ([`trucks_table_analysis.sql`](./trucks_table_analysis.sql))
Assesses truck availability, fleet age, and manufacturer mix to support maintenance planning:
* **Operational Readiness by Terminal:** Breaks down total trucks into `Active`, `Maintenance`, and `Inactive` counts per `home_terminal`.
* **Fleet Acquisition Timeline:** Tracks annual truck acquisitions over time using `EXTRACT(YEAR FROM acquisition_date)`.
* **Fleet Age Brackets:** Categorizes trucks into age brackets (`0-5 years`, `6-10 years`, `Over 10 years`) to gauge fleet modernization.
* **Manufacturer Market Share & Age Range:** Calculates each manufacturer's percentage share of the fleet alongside their oldest and newest `model_year` to identify aging equipment groups that require higher maintenance budgets.

---

### 3. Delivery & Facility Schedule Performance ([`delivery_events_table_analysis.sql`](./delivery_events_table_analysis.sql))
Measures on-time reliability, bottleneck cities, and facility detention times:
* **Network-Wide Event Summary:** Summarizes total shipment events split by `Pickup` vs. `Delivery` and `on_time_flag` status.
* **Pickup vs. Delivery Efficiency:** Compares on-time completion percentages between pickups and deliveries.
* **High-Delay City Identification:** Flags cities with the highest late-event percentages (filtered to high-volume locations with `>= 100` events).
* **Facility Efficiency Ranking:** Uses the `RANK()` window function to rank facilities (`>= 100` events) by on-time percentage alongside average `detention_minutes`.
* **Shipment Volume Hotspots:** Identifies the top cities and states handling the highest volume of shipment events.

---

## 💡 Highlighted SQL Techniques
* **Window Functions:** `LAG()`, `RANK()`, and `SUM(COUNT(*)) OVER ()` for period-over-period comparisons, ranking, and percentage-of-total calculations.
* **Conditional Aggregation:** `COUNT(*) FILTER (WHERE ...)` for clean, readable multi-metric summaries without complex `CASE` nesting.
* **Common Table Expressions (CTEs):** `WITH` clauses to structure multi-step aggregations cleanly.
* **Date & Interval Manipulation:** `EXTRACT()`, `AGE()`, and `COALESCE()` for accurate tenure and time-series calculations.
* **Data Filtering & Segmentation:** `CASE WHEN` bucketing and `HAVING` thresholds to filter out low-volume noise.

---

## 💻 Sample Query (`delivery_events_table_analysis.sql`)
```sql
-- Ranking facility efficiency by on-time percentage and average detention time
SELECT
    RANK() OVER (ORDER BY COUNT(*) FILTER (WHERE on_time_flag = true) * 100.0 / COUNT(*) DESC) AS performance_rank,
    facility_id,
    COUNT(*) AS total_events,
    COUNT(*) FILTER (WHERE on_time_flag = true) AS ontime_events,
    ROUND(COUNT(*) FILTER (WHERE on_time_flag = true) * 100.0 / COUNT(*), 2) AS ontime_percentage,
    ROUND(AVG(detention_minutes), 2) AS avg_detention_minutes
FROM 
    delivery_events
GROUP BY 
    facility_id
HAVING
    COUNT(*) >= 100
ORDER BY
    performance_rank;
```

---

## 🚀 How to Reproduce This Project
1. **Create the Schema:** Execute [`create_tables.sql`](./create_tables.sql) in PostgreSQL to create the tables and foreign key relationships.
2. **Load the Data:** Import the corresponding logistics CSV files into your PostgreSQL database. (Can be done in sql with code or in pgAdmin4 menu driven)
3. **Run the Analyses:** Execute `drivers_table_analysis.sql`, `trucks_table_analysis.sql`, and `delivery_events_table_analysis.sql` in VS Code or pgAdmin 4 to generate the summary tables. (Note: Each sets code must be executed alone. I have seperated each sets of codes with a comment about the following code)


There are other tables as csv in the data folder too. I'm saving the analysis for another day perhaps. 
Thank You!
