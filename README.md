# Online Sales Project

## Overview
This project analyzes online sales data using **SQLite** and **Python (Pandas & Matplotlib)**.  
It includes data cleaning, aggregation, visualization, and final reporting. The goal is to provide insights into sales trends, top products, and category performance.

## Project Structure

- `raw/` : Original raw data from the client
- `staging/` : Processed data ready for analysis
- `sql/` : SQL scripts for data cleaning and analysis
- `deliverable/` : Analysis outputs: charts (PNG) and Excel files
- `docs/` : Project documentation
- `final_analysis.ipynb` : Jupyter Notebook for analysis and visualization
- `customer_project.db` : SQLite database with all tables
- `README.md` : This file

## Contents

- **raw/**: Contains the original sales data files.  
- **staging/**: Temporary folder for processed or cleaned data.  
- **sql/**: SQL scripts used for cleaning and aggregating the data.  
- **deliverable/**: Contains:
  - `category_sales.png` / `.xlsx`  
  - `monthly_sales.png` / `.xlsx`  
  - `top_products.png` / `.xlsx`  
- **docs/**: Contains project documentation like `project_overview.md` and `report_summary.md`.  
- **final_analysis.ipynb**: Jupyter Notebook with step-by-step analysis and visualizations.  
- **customer_project.db**: SQLite database containing the data tables.

## How to Run

1. Open **Jupyter Notebook** and run `final_analysis.ipynb`.  
2. Ensure the database `customer_project.db` is in the project root folder.  
3. The Notebook will generate all charts and Excel files in the `deliverable/` folder.  

## Notes

- The `.ipynb_checkpoints/` folder is created automatically by Jupyter and does **not** need to be uploaded.  
- This project is ready to be uploaded to GitHub.  
- All raw data included here is sample data for analysis purposes.