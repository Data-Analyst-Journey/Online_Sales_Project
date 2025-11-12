# 🛍️ Online Sales Analysis Report

**Analyst:** Samané  
**Date:** November 2025  
**Database:** SQLite (`customer_data` table)

---

## 1️⃣ Overview

This project analyzes sales performance from an online store database.  
The dataset includes customer transactions with the following columns:

- `customer_id`
- `product`
- `category`
- `date`
- `quantity`
- `price`

The goal is to identify sales trends, top-performing products, and customer spending behavior to support data-driven business decisions.

---

## 2️⃣ Data Cleaning Summary

Main cleaning steps applied (in `data_cleaning.sql`):

- Removed duplicate transactions.  
- Fixed missing or incorrect values in `quantity` and `price`.  
- Standardized date formats (YYYY-MM-DD).  
- Ensured correct data types for numeric and date fields.  
- Trimmed unnecessary spaces and unified product/category naming.

✅ The cleaned dataset is now consistent and ready for analysis.

---

## 3️⃣ Sales Analysis Summary

Performed analyses (in `data_analysis.sql`):

| Analysis | Description | Key Finding |
|-----------|--------------|-------------|
| **Total & Average Sales** | Calculated total revenue and average sale value | Overall strong sales performance with stable order values |
| **Category Performance** | Sum and average sales per product category | Electronics generated the highest revenue |
| **Top Products** | Ranked top 10 best-selling products | A few high-demand items drive most of the revenue |
| **Customer Behavior** | Measured total and average spending per customer | A small group of repeat buyers contribute most of the sales |
| **Monthly Trends** | Aggregated sales by month | Noticeable increase during seasonal campaigns |
| **Revenue Share** | Calculated each category’s percentage of total revenue | Top 3 categories cover ~80% of total sales |

---

## 4️⃣ Key Insights (What the Data Tells Us)

1. **Electronics** and **Home Appliances** dominate total revenue.  
2. **Repeat customers** are significantly more valuable than one-time buyers.  
3. **Average order value (AOV)** remains steady — suggesting consistent pricing.  
4. **Seasonal trends** indicate peak sales in November and December.  
5. **A few top products** account for most of the income — focus on inventory and marketing for those.

---

## 5️⃣ Recommendations

- Prioritize marketing budget on **top-performing categories** (Electronics & Home).  
- Encourage **customer loyalty programs** for repeat buyers.  
- Prepare inventory and campaigns for **holiday seasons**.  
- Review **low-performing categories** for potential product removal or price adjustment.

---

## 6️⃣ Next Steps

- Create Power BI / Tableau dashboard for visualization.  
- Automate monthly report generation using SQL scripts.  
- Present insights to stakeholders for decision-making.

---

**End of Report**