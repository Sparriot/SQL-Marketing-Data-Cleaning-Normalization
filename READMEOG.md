# SQL Marketing Data Cleaning & Normalization (Kaggle Dataset)

## 🚀 Project Overview
This project focuses on the **Data Cleaning and Structural Normalization** of a marketing dataset sourced from Kaggle. The primary goal was to transform a "dirty" raw table into a clean, relational schema ready for Business Intelligence (BI) tools like Excel or Power BI.

## 🛠️ Key Challenges Addressed
* **Inconsistent Naming:** Fixed multiple variants of regions (e.g., "NORTH", "Norht", "Nort" -> "North").
* **Channel Normalization:** Resolved duplicate channel entries (e.g., "Socail Media", "Social_Media" -> "Social Media") while maintaining **Unique Constraint Integrity**.
* **Missing & Erroneous Data:** Filtered `NaN` values and empty strings in critical metrics like `CLV` (Customer Lifetime Value) and `Ad Spend`.

## 🏗️ Technical Approach
1. **Schema Separation:** Created a `Fact Table` and `Dimension Tables` to optimize storage and query performance.
2. **Data Mapping:** Used `CASE` statements and `LIKE` operators to consolidate categories.
3. **Integrity Checks:** Implemented `FOREIGN KEY` relationships and verified record counts pre-and-post cleaning.

## 📁 Repository Structure
* `/scripts`: SQL scripts with the full cleaning pipeline.
* `/data`: (Optional) Link to the original Kaggle dataset.
