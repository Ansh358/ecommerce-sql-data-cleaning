# 🛒 End-to-End SQL Data Cleaning: Indian E-Commerce Dataset

## 📌 Project Overview
Data quality is the foundation of reliable analytics. This project demonstrates an end-to-end data cleaning and standardization pipeline using SQL (MySQL). The raw dataset contained messy, unstructured e-commerce sales records plagued with inconsistent date formats, invalid contact information, duplicate transactions, and incorrect data types. 

Through a series of advanced SQL queries, I transformed this dirty data into a structured, optimized, and business-ready relational database format.

## 🛠️ Key SQL Techniques Applied
* **Advanced Deduplication:** Utilized Window Functions (`ROW_NUMBER() OVER(PARTITION BY...)`) to identify and eliminate duplicate orders.
* **String Manipulation & Regex:** Cleaned inconsistent phone numbers and prices using `REGEXP_REPLACE()`, and standardized textual data (names, cities) using `CONCAT()`, `UPPER()`, `LOWER()`, and `TRIM()`.
* **Complex Date Handling:** Unified three completely different date formats into a standard SQL `DATE` format using `CASE` statements and `STR_TO_DATE()`.
* **Data Imputation:** Calculated and populated missing delivery dates based on standard shipping intervals using `DATE_ADD()`.
* **Schema Modification:** Used `ALTER TABLE` and `MODIFY` to enforce strict, memory-optimized data types (e.g., converting text to `DECIMAL`, `INT`, and `DATE`).
* **Data Quality Audits:** Built validation queries to track null distributions, flag invalid emails (`NOT LIKE '%@%.%'`), and identify logical errors (e.g., negative prices or invalid ratings).

## 📂 Files in this Repository
1. `indian_ecommerce_dirty_project2.csv` - The raw, uncleaned dataset containing the initial messy records.
2. `OnlineSalesAnalysis.sql` - DDL scripts for database creation and initial table setup (`Uncleaned_Customer_Sales` and `Customer_Sales`).
3. `Cleaning.sql` - The core data manipulation script handling deduplication, regex cleaning, string formatting, and data imputation.
4. `datatype_conversion.sql` - Scripts dedicated to schema optimization and strict data type casting.
5. `Queries.sql` - Data Quality Assurance (QA) scripts used to audit the data and identify nulls, invalid emails, and outliers.

## 🚀 How to Run
1. Create a database in your SQL environment (e.g., MySQL Workbench).
2. Run `OnlineSalesAnalysis.sql` to create the table structures.
3. Import `indian_ecommerce_dirty_project2.csv` into the `Customer_Sales` table.
4. Execute `Cleaning.sql` step-by-step to clean the records.
5. Execute `datatype_conversion.sql` to finalize the schema.
6. Run `Queries.sql` to verify the final data quality.

## 👨‍💻 About the Author
**Ansh Vinayak Sakpal** *B.Sc. Data Science | Aspiring Data Analyst* Passionate about leveraging data to drive business decisions. Actively building projects involving relational databases, data wrangling, and predictive modeling. 

* **LinkedIn:** www.linkedin.com/in/ansh-sakpal
* **Email:** anshsakpal.ds@gmail.com
