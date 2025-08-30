# MavenMovies — Rental Analytics (SQL + Excel)

## Project Highlights
- Designed and implemented an end-to-end analytics workflow on the **MavenMovies (Sakila)** database.  
- Built reusable **SQL queries** to explore rentals, payments, films, stores, categories, and staff performance.  
- Packaged outputs into an **Excel dashboard** with trend and ranking visualizations.  
- Derived actionable business insights, e.g., **July 2005 peak rentals**, **3 PM as busiest rental hour**, and **Store 2 (Australia)** leading revenue.  

---

## Overview
This project analyzes movie rental activity to answer **when customers rent**, **what they rent**, and **which stores and staff drive performance**.  

The project combines **SQL** for data extraction and cleaning with **Excel** for visualization and dashboarding, demonstrating an efficient analytics pipeline from raw data to insights.  

---

## Objectives
- Track rental trends across **months and hours**.  
- Identify **top-performing films and categories**.  
- Compare **store-level revenues** and **staff contributions**.  
- Translate findings into **business recommendations** for operations, marketing, and merchandising.  

---

## Data & Model
The database used is the **MavenMovies (Sakila)** schema.  

**Core tables include:**  
- `rental` → Records of customer rentals (linked to `inventory`, `customer`, `staff`).  
- `payment` → Payments made, tied to rentals and staff.  
- `inventory` → Copies of films at stores.  
- `film`, `film_category`, `category` → Film details and genre classification.  
- `store`, `staff`, `customer` → Organizational entities and participants.  
- `address`, `city`, `country` → Geographic hierarchy.  

**Supplementary entities & views:**  
- `actor`, `film_actor`, `actor_award`, `actor_info`.  
- `sales_by_store`, `sales_by_film_category`, `film_list`, `staff_list`, `customer_list`.  
- Procedures like `rewards_report` and functions like `get_customer_balance`.  

**ERD Reference:**  

![ERD_Diagram](/mavenmovies-sql-analytics/images/erd.png)

## Tools & Technologies
- **SQL (MySQL)** → querying, aggregation, schema exploration  
- **Microsoft Excel** → trend analysis and dashboard building  
- **MySQL Workbench** → ERD generation and schema management  

---

## Methodology

### Data Understanding
- Reverse-engineered schema into an **ERD**.  
- Identified key relationships across **rentals, payments, films, categories, and stores**.  

### SQL Query Development
- Wrote modular queries to answer core business questions:  
  - Rental trends  
  - Peak times  
  - Top films/categories  
  - Store revenues  
  - Staff sales  

### Data Export & Visualization
- Exported SQL query outputs into **Excel**.  
- Built line and bar charts for:  
  - Monthly rentals  
  - Hourly peaks  
  - Top films/categories  
  - Revenue by store/staff  

### Insight Generation
- Interpreted patterns into **actionable insights** and **business recommendations**.  

---

## Key Insights
- **Rental Activity:** July 2005 recorded the highest rentals (6,709); busiest rental time = 3 PM, dominated by Sci-Fi.  
- **Film Performance:** Bucket Brotherhood led with 34 rentals and strong revenue contribution.  
- **Category Trends:** Sports was the most popular genre with over 1,100 rentals.  
- **Store Comparison:** Store 2 (Australia) outperformed, generating **33K+ revenue units**.  
- **Staff Contribution:** Mike Hillyer topped staff sales with **33.5K units**.  

---

## Recommendations
- **Content Strategy:** Invest more in Sports & Sci-Fi films; promote best-sellers like Bucket Brotherhood.  
- **Operations:** Allocate additional staff resources during afternoon peak hours (2–4 PM).  
- **Store Strategy:** Use Store 2’s **genre + rating mix** as a model for underperforming stores.  
- **Marketing:** Launch targeted promotions around weekends and high-performing genres.  

---

## Deliverables
- **SQL Scripts** → `project-queries.sql` (all analysis queries)  
- **Excel Dashboard** → `dashboard.xlsx` (visual insights)  
- **ERD Diagram** → `/images/`  
- **Project Documentation** → `README` (this file)  

---

## How to Reproduce
1. Import the provided schema using `data.sql`.  
2. Run queries from `project-queries.sql` in your SQL client.  
3. Export query results into Excel and refresh the linked charts in `dashboard.xlsx`.    

---

## Learnings
- Practiced **end-to-end SQL analytics lifecycle** (schema → queries → insights).  
- Enhanced skills in **query optimization, joins, aggregations, and using views/procedures**.  
- Built an **Excel dashboard** to communicate business insights visually.  

---

## Author

**Ritik Kaithwar**
