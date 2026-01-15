# Zepto-Sales-Analysis-
**Zepto Inventory & Sales Performance Analysis (SQL)**
This project features a comprehensive end-to-end data exploration and cleaning process using MySQL to analyze product inventory and pricing strategies for Zepto, a leading quick-commerce platform. The analysis focuses on transforming raw data into actionable business insights, specifically targeting inventory health, revenue estimation, and consumer value trends.

**🔍 Project Overview**
The core objective of this analysis was to move from raw, unformatted data to a structured format capable of answering critical business questions. The workflow began with extensive Data Cleaning and Pre-processing, which included:
Schema Standardization: Renaming corrupted column headers (e.g., fixing encoding issues in the category column) and modifying data types to DECIMAL for financial accuracy.
Data Integrity: Identifying and removing rows with zero-value MRPs and handling null values across critical fields like availableQuantity and discountedSellingPrice.
Unit Correction: Standardizing currency values by adjusting decimal scales to reflect true market pricing.

**📈 Business Insights & Query Highlights**
Once the data was cleaned, I implemented complex SQL queries to extract deep-dive insights into Zepto's operational efficiency:
Revenue Optimization: Calculated the Total Estimated Revenue per category by correlating availableQuantity with discountedSellingPrice. This helps identify which product segments are high-value drivers for the warehouse.
Pricing Strategy: Developed a "Price per Gram" metric for products over 100g to identify "best-value" items from a customer perspective.
Inventory Categorization: Utilized CASE statements to segment products into Low, Medium, and Bulk weight categories, allowing for better logistics and storage planning.
Risk Assessment: Isolated high-MRP products that are currently Out of Stock, highlighting missed revenue opportunities.
_Discount Analysis:_ Identified the top 5 categories offering the highest average discounts to understand Zepto’s promotional aggressiveness in specific market segments.

**🛠️ Tech Stack**
Database: MySQL / SQL Server
Techniques: Data Cleaning, Aggregate Functions (SUM, AVG), Data Type Casting, Conditional Logic (CASE), Grouping/Sorting, and Data Normalization.
