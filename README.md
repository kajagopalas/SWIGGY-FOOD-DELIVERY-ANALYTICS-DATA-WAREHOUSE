# Swiggy Food Delivery Analytics — Data Warehouse & BI Suite

**End-to-End SQL Server Data Warehousing | Automated ETL Orchestration | 120-Query Analytical Suite**

An end-to-end SQL Server data warehousing, scheduled ETL orchestration, and business intelligence analytics solution simulating real-world food delivery operations. Built to senior/mid-level Data Analyst, BI Developer, and SQL Developer standards (4+ years of experience), it covers staging-to-production data movement, snowflake schema trade-offs, operational reliability, unit economics, and data-quality auditing.

---

## Project Snapshot

| Area | Specification |
|:--|:--|
| **Database Engine** | Microsoft SQL Server (SQL Server 2022 Developer Edition / SSMS) |
| **Warehouse Architecture** | Two-tier Snowflake Schema across `Swiggy_Staging` (14 `_Stg` tables) and `Swiggy` (14 `Prod` tables) |
| **Source Datasets** | 14 structured CSV files (`Fact_Orders.csv`, `Fact_Order_Items.csv`, and 12 dimension files) |
| **ETL Orchestration** | SQL Server Agent jobs scheduled every 4 hours (`Staging_Deletion` → `BULK INSERT` → idempotent `MERGE`) |
| **Analytics & BI Layer** | 120 progressive SQL queries (Tiers 1–4), schema-bound/indexed views, parameterized stored procedures, and DML triggers |
| **Target Roles** | Data Analyst, BI Developer, and T-SQL / Data Warehouse Engineer (4+ Years Experience) |

---

## 1. Architecture & Data Models

The diagrams below present the end-to-end ETL pipeline first, followed by the production Snowflake schema ERD and the staging Snowflake schema ERD with exact column types, lengths, and precisions.

### 1.1 End-to-End ETL Pipeline Architecture

<a href="Docs/End-to-End%20ETL%20Pipeline%20Architecture.png">
  <img src="Docs/End-to-End%20ETL%20Pipeline%20Architecture.png" alt="End-to-End ETL Pipeline Architecture" width="900" />
</a>

- **Overview:** 5-stage automated data pipeline from source CSV files through SQL Server Agent, `Swiggy_Staging`, and `MERGE` upserts into `Swiggy`.

### 1.2 Production Snowflake Relationship Model (ERD)

<a href="Docs/Production%20Snowflake%20Relationship%20Model%20%28ERD%29.png">   <img src="Docs/Production%20Snowflake%20Relationship%20Model%20%28ERD%29.png" alt="Production Snowflake Relationship Model ERD" width="900" /> </a>

- **Overview:** Production Snowflake ERD showing `Fact_Orders` and `Fact_Order_Items` connected to normalized core dimensions and sub-dimensions.

### 1.3 Staging Snowflake Relationship Model (ERD)

<a href="Docs/Staging%20Snowflake%20Relationship%20Model%20%28ERD%29.png">
  <img src="Docs/Staging%20Snowflake%20Relationship%20Model%20%28ERD%29.png" alt="Staging Snowflake Relationship Model ERD" width="900" />
</a>

- **Overview:** `Swiggy_Staging` schema ERD detailing all 14 `_Stg` tables with exact SQL column data types, lengths, and precisions.

### 1.4 Architectural Trade-Offs (Snowflake vs. Flat Star Schema)

- **Normalization & Maintainability**
  - Separating sub-dimensions (`Dim_City` from `Dim_Zone`, `Dim_Membership` from `Dim_Customer`, `Dim_Vehicle_Type` from `Dim_Delivery_Partner`, and `Dim_Cuisine` / `Dim_Category` from `Dim_Restaurant` and `Dim_Menu_Item`) prevents redundant attribute storage.
  - Reduces update anomalies when commission rates, per-km allowances, or loyalty tiers change.
- **Query & Indexing Balance**
  - Multi-tier joins introduce extra join paths during ad-hoc queries.
  - Mitigated through primary/foreign key indexing, reusable reporting views, and schema-bound indexed views on frequently queried aggregations.

---

## 2. Schema & Warehouse Design (14 Tables)

Both `Swiggy_Staging` and `Swiggy` contain 14 tables covering order execution, basket line items, customers, restaurants, delivery partners, payment methods, and calendar dates.

| Table Name (Prod / _Stg) | Tier / Role | Key Attributes & Analytical Purpose |
|:--|:--|:--|
| `Fact_Orders` | Fact Table | **Attributes:** Order status, timestamps, distance (km), prep & total delivery mins, gross food amount, delivery fee, packaging charge, discount, GST, tip, net order amount, customer rating. **Purpose:** Core grain for order volume, delivery SLA/turnaround times, revenue/unit economics, discounts, and ratings analysis. |
| `Fact_Order_Items` | Fact Table | **Attributes:** Line-item order detail linking `Order_ID` and `Menu_Item_Id` with quantity, unit price, item total amount, and customization notes. **Purpose:** Basket composition, item-level sales mix, attachment rates, and customization trends. |
| `Dim_Customer` | Core Dimension | **Attributes:** Customer profile, email, phone, signup date, linked to `Zone_Id` and `Membership_ID`. **Purpose:** Customer cohort/tenure slicing, retention analysis, and demographic/location grouping. |
| `Dim_Membership` | Sub-Dimension | **Attributes:** Membership tier name, subscription fee, extra discount %, and free delivery limit. **Purpose:** Evaluating subscriber vs. non-subscriber behavior, fee realization, and discount impact. |
| `Dim_Zone` | Sub-Dimension | **Attributes:** Delivery zone name, pincode, high-demand zone flag, linked to `City_Id`. **Purpose:** Micro-market performance, surge/high-demand zone comparisons, and hyperlocal delivery efficiency. |
| `Dim_City` | Sub-Dimension | **Attributes:** City name, state, and geographic region. **Purpose:** Regional, state, and city-level rollups across orders, revenue, and supply. |
| `Dim_Restaurant` | Core Dimension | **Attributes:** Restaurant name, rating, cost for two, pure-veg flag, commission %, linked to `Zone_Id` and `Cuisine_ID`. **Purpose:** Merchant performance, commission revenue tracking, pure-veg vs. non-veg mix, and price-tier analysis. |
| `Dim_Cuisine` | Sub-Dimension | **Attributes:** Cuisine name, veg-friendly flag, and benchmark average prep time (minutes). **Purpose:** Cuisine popularity, veg-friendly filtering, and actual vs. benchmark kitchen prep-time variance. |
| `Dim_Menu_Item` | Core Dimension | **Attributes:** Menu item name, veg indicator, base price, linked to `Restaurant_ID` and `Category_ID`. **Purpose:** Item-level pricing, veg/non-veg dish performance, and menu catalog analysis. |
| `Dim_Category` | Sub-Dimension | **Attributes:** Category name and preferred meal slot. **Purpose:** Meal-slot (breakfast, lunch, dinner, late-night) and dish-category breakdowns. |
| `Dim_Delivery_Partner` | Core Dimension | **Attributes:** Partner name, rating, joining date, active status, linked to `Zone_Id` and `Vehicle_Type_ID`. **Purpose:** Fleet availability, rider tenure/rating cohorts, and active vs. inactive partner tracking. |
| `Dim_Vehicle_Type` | Sub-Dimension | **Attributes:** Vehicle model name, fuel category, max speed (km/h), and per-km allowance (INR). **Purpose:** Fleet cost/allowance modeling, speed vs. delivery-time correlation, and fuel-type breakdowns. |
| `Dim_Date` | Dimension | **Attributes:** Full date, day of week, weekend indicator, month, quarter, year, and festival/event flag. **Purpose:** Time-series trends, weekday vs. weekend patterns, seasonality, and festival/event spikes. |
| `Dim_Payment_Method` | Dimension | **Attributes:** Payment method name, category, provider type, and gateway fee %. **Purpose:** Payment mix, gateway fee cost analysis, and provider/method reliability or preference. |

---

## 3. Automated ETL Pipeline & Operational Reliability

Staging ingestion and warehouse synchronization are automated using SQL Server Agent jobs across `Swiggy_Staging` and `Swiggy`.

### 3.1 Pipeline Execution Flow

- **Stage 1 — Source CSV Files**
  - 14 CSV files (12 dimension datasets and 2 fact datasets) serve as the source feed.
- **Stage 2 — Scheduled Agent Job (`Staging Deletion & Loading Data in Staging & Again Merging into Prod from staging`)**
  - Configured as a recurring daily job running every 4 hours (12:00 AM to 11:59 PM):
  - **Step 1 (`Staging_Deletion`):** Executes `EXEC [dbo].[Staging_Deletion]` in `Swiggy_Staging` to clear existing staging rows.
  - **Step 2 (`Staging_Load`):** Executes `EXEC [dbo].[Staging_Load]` to bulk-load CSV data into the 14 `_Stg` tables.
  - **Step 3 (Triggering `Staging_To_Prod`):** Calls `EXEC msdb.dbo.sp_start_job @job_name = 'Staging_To_Prod'` to trigger the production merge workflow.
- **Stages 3 & 4 — Idempotent MERGE Synchronization (`MergingStg_Prod`)**
  - Validates staging counts (`EXEC Staging_Records`) and runs ordered T-SQL `MERGE` statements.
  - Updates matched rows (`WHEN MATCHED`) and inserts new rows (`WHEN NOT MATCHED BY TARGET`) while preserving referential integrity.
- **Stage 5 — Production Verification**
  - Populates `Swiggy` production tables and validates row counts using `EXEC Prod_Records`.

### 3.2 Operational & Reliability Guardrails

- **Service Account Permissions**
  - `BULK INSERT` runs under the SQL Server / Agent account context (such as `SQLAgent$SQLDEV`).
  - Requires Read & Execute access to the source CSV folder.
- **Database Option Tuning**
  - `Auto Close` is set to `False` on `Swiggy`.
  - Avoids repeated database close/reopen overhead across scheduled jobs and queries.
- **Idempotency & Data Quality Audits**
  - `MERGE` upserts support repeatable, safe re-runs.
  - Reconciliation and orphan-key audit queries verify financial math and relational integrity.

---

## 4. SQL Analytics, Views, Procedures & Triggers

### 4.1 Progressive Analytical Query Suite (120 Queries — Tiers 1 to 4)

- **Tier 1 — Basic (`Q001–Q030`)**
  - Filtering, aggregations, and NULL/blank checks.
  - Top-N rankings and core `INNER JOIN` queries.
- **Tier 2 — Intermediate (`Q031–Q060`)**
  - Snowflake multi-table joins and `CASE WHEN` conditional pivots.
  - Delivery speed/distance tiers, meal-period hour bucketing, and anti-join orphan checks.
- **Tier 3 — Upper-Intermediate (`Q061–Q090`)**
  - Window functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`, `LEAD`, `NTILE`, `PERCENT_RANK`).
  - Cumulative running totals, 3-day/5-day moving averages, Pareto 80/20 concentration, and repeat-order analysis.
- **Tier 4 — Advanced & Production Audits (`Q091–Q120`)**
  - Financial formula audits, line-item math reconciliation, foreign-key orphan audits, and status-vs-rating anomaly checks.
  - Unit economics & contribution margin, discount burn ROI, composite delivery partner SLA scoring, RFM segmentation, and bottleneck analysis.

### 4.2 Views, Stored Procedures & DML Triggers

- **`vw_Order_Profit`**
  - Calculates order-level commission earned, rider cost, and net profit across order, date, city, and restaurant attributes.
- **`vw_Delivery_Delay`**
  - Tracks kitchen prep variance against benchmark prep times, including rider travel duration.
- **`vw_Customer_Value` & `Agg_Fact_Orders_SCHEMABINDING_VW`**
  - Schema-bound views supporting customer value metrics and daily customer rollups, with unique clustered index `UCI_CI_CN_TN` on `vw_Customer_Value`.
- **Parameterized Stored Procedures**
  - Includes `Sp_vw_Customer_Value`, `SP_vw_Delivery_Delay`, and `SP_vw_Order_Profit` for filtered metric lookup.
- **DML Audit Triggers on `dbo.Fact_Orders`**
  - `AFTER INSERT`, `AFTER UPDATE`, and `AFTER DELETE` triggers using `SET NOCOUNT ON` to log data modifications.

---

## 5. Repository Structure & Getting Started

<a href="Repository%20Structure.png">
  <img src="Repository%20Structure.png" alt="Swiggy-Food-Delivery-Analytics Repository Structure" width="900" />
</a>

### 5.1 Setup & Execution Steps

1. **Provision Databases & Settings**
   - Create `Swiggy_Staging` and `Swiggy` in SQL Server.
   - Configure folder permissions for the SQL Server Agent account and set `Auto Close` to `False`.
2. **Deploy Schema & Objects**
   - Create the 14 staging and 14 production tables.
   - Deploy scripts from `Views/`, `Stored_Procedures/`, and `Triggers/`.
3. **Run ETL & Validate**
   - Execute the SQL Server Agent schedule/job to delete staging rows.
   - Run `BULK INSERT` on CSVs and `MERGE` into `Swiggy`.
4. **Run Analytical & Audit Queries**
   - Execute queries in `SWIGGY FOOD DELIVERY ANALYTICS.txt` across Tiers 1–4.
   - Cover reporting, unit economics, and data-quality checks.

### 5.2 Quick Troubleshooting (`SSMS TS.docx`)

- **Error 26 (Server/Instance Not Found)**
  - Confirm SQL Server and SQL Server Agent services are running in `services.msc`.
  - Verify that TCP/IP is enabled in SQL Server Configuration Manager.

> [!IMPORTANT]
> **Disclaimer — Personal Portfolio Project:** This repository is built solely with **synthetic/simulated data** for learning and demonstration purposes. It is **not affiliated with, sponsored by, or endorsed by Swiggy**.
