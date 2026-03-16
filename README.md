# Marketing Data Engineering: ROI Normalization Project

## 🎯 Project Overview
This project demonstrates a complete **ETL (Extract, Transform, Load)** workflow using a marketing dataset. The objective was to transition from a flat, "dirty" CSV file into a normalized relational database structure to accurately calculate the **Return on Investment (ROI)** across various regions and marketing channels.

## 🛠️ Technical Challenges Addressed
* **Database Normalization:** Migrated flat data into a relational schema (Fact and Dimension tables) to ensure data integrity and reduce redundancy.
* **Data Scrubbing:** Resolved string inconsistencies (e.g., merging 'Nort', 'nor', and 'North' into a standardized 'North' category).
* **Constraint Management:** Handled `UNIQUE constraint` failures during deduplication by strategically re-mapping foreign keys before removing redundant records.
* **Environment Optimization:** Managed local SQL execution within a Linux Mint environment, troubleshooting file permissions and ensuring data persistence.
**Memory Optimization:** Optimized SQL queries to run efficiently on high-constraint hardware (2GB RAM).

## 🧠 The Cleaning Logic (SQL Implementation)

### 1. Relational Schema Setup
To improve integrity, a master `channels` table was created. This ensures each marketing channel has a unique identifier, preventing spelling variations from skewing the final analysis.

```sql
CREATE TABLE channels (
    channel_id INTEGER PRIMARY KEY AUTOINCREMENT,
    channel_name TEXT UNIQUE
);

### 2. Strategic Data Transformation

A marketing_final table was generated through a JOIN operation, filtering out NaN values and empty strings that would otherwise corrupt the numerical ROI calculations.

### 3. The "Social Media" Incident (Deduplication)A key part of the process involved merging multiple naming conventions (e.g., Social_Media, socialmedia, social Media) into one single entity.Identified the primary ID for the "Social Media" record.Re-mapped all existing transaction records in the fact table to that primary ID.Deleted the redundant name entries from the dimension table to maintain a "Clean Source of Truth."

###📊 Final Results: The project concludes with a calculated Average ROI (Return on Investment) per channel and region.ROI Formula used:$$ROI = \frac{Customer Lifetime Value - Ad Spend}{Ad Spend}$$

###Key Insights
Top Performer: The Affiliate channel in the North region showed the highest efficiency with an ROI of 1811.12.
Regional Dominance: The North region consistently outperformed others across almost all marketing channels.

* **Efficiency Gaps:** Channels like Email in the South showed significantly lower ROI (6.4), suggesting a need for strategy reallocation.

###🚀 How to Run (Linux Mint / Ubuntu):

a. Clone the repository:
Bash git clone [https://github.com/your-username/survival-repository.git](https://github.com/your-username/survival-repository.git)
cd survival-repository/marketing-project
b. Run the cleaning script:
Ensure you have sqlite3 installed and your marketing.csv in the folder.
c. Bash sqlite3 marketing_data.db < cleaning_script.sql
d. View the report:The process will generate a file named reporte_ROI_marketing.csv in your directory.

💻 Tech StackEngine: SQLite3 
OS: Linux Mint
Language: SQL (DDL, DML)
Format: CSV / Relational Database (.db)

🛠️ Hardware Environment (The Survival Rig)
Workstation: Intel Pentium i3 2120 @ 3.30GHz
Operating System: Linux Mint (XFCE/Cinnamon)
