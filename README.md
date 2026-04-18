# E-Commerce Customer Purchase Analysis

A multi-tool data analysis project that examines e-commerce customer purchasing behavior across cities, products, and spending tiers — implemented in **Python**, **SQL**, and **Excel** to demonstrate cross-platform analytical skills.

---


## Overview

This project performs **Customer Purchase Analysis** on a 20-record e-commerce dataset spanning three Indian cities (Mumbai, Pune, Nagpur) and four product categories (Mobile, Laptop, Tablet, Headphones). The same analytical questions are answered using three different tools, showcasing the versatility of each approach.

## Dataset

The dataset contains **20 transaction records** with the following schema:

| Column          | Type    | Description                        |
| --------------- | ------- | ---------------------------------- |
| `customer_id`   | INT     | Unique identifier for each customer |
| `customer_name` | VARCHAR | Name of the customer                |
| `city`          | VARCHAR | City of the customer (Pune, Mumbai, Nagpur) |
| `product`       | VARCHAR | Product category purchased          |
| `quantity`      | INT     | Number of units bought              |
| `price`         | INT     | Unit price of the product (₹)       |

### Product Catalog

| Product     | Unit Price (₹) |
| ----------- | -------------- |
| Laptop      | 60,000         |
| Tablet      | 25,000         |
| Mobile      | 20,000         |
| Headphones  | 2,000          |

---

## Project Structure

```
ecommerce-customer-purchase-analysis/
│
├── python-implementation.ipynb        # Jupyter Notebook — full Python analysis
├── sqlscript.sql                      # MySQL script — schema + queries
├── excel-implementation-purchase-analysis.xlsx  # Excel workbook with analysis and the pivot tables
├── purchases.csv                      # Source dataset
├── requirements.txt                   # Python dependencies
└── README.md                          # You are here
```

---

## Analysis Objectives

The project answers three core business questions:

1. **Top Customers** — Who are the highest-spending customers?
2. **Product Popularity** — Which products sell the most units?
3. **City-wise Revenue** — How is revenue distributed across cities?

A derived column, `total_purchase` (`quantity × price`), is engineered to power these aggregations.

---

## Implementations

### Python Implementation

**File:** `python-implementation.ipynb`

Uses **Pandas** for data manipulation and **Matplotlib** for visualization. The notebook walks through:

1. **Data Ingestion** — Loading the CSV into a DataFrame
2. **Feature Engineering** — Creating the `total_purchase` column via vectorized operations
3. **Aggregation** — Grouping by customer, product, and city (mirroring SQL `GROUP BY`)
4. **Visualizations:**
   -  **Bar Chart** — Units sold per product (inventory demand analysis)
   -  **Pie Chart** — Revenue contribution by city (geographic profitability)
5. **Insight Synthesis** — Business recommendations based on findings

###  SQL Implementation

**File:** `sqlscript.sql`

A pure MySQL script that:

1. Creates the `EcommerceDB` database and `Sales` table
2. Inserts all 20 records
3. Runs analytical queries:
   - `SELECT *` — Full data view
   - `GROUP BY customer_name` — Total spending per customer (sorted descending)
   - `GROUP BY product` with `LIMIT 1` — Most purchased product by quantity
   - `GROUP BY city` — City-wise revenue breakdown

###  Excel Implementation

**File:** `excel-implementation-purchase-analysis.xlsx`

A spreadsheet-based analysis using Excel formulas, pivot tables, and/or charts to answer the same business questions — ideal for stakeholders who prefer a no-code approach.

---

## Key Insights

| Insight | Detail |
| ------- | ------ |
|  **Top Revenue City** | Mumbai leads in total revenue, driven by high-ticket Laptop purchases |
|  **Most Popular Product** | Mobiles dominate in units sold across all three cities |
|  **Growth Opportunity** | Nagpur shows high transaction frequency for Mobiles & Headphones — a prime candidate for premium product discount campaigns to increase AOV |

---

## Getting Started

### Prerequisites

- Python 3.10+ and pip
- MySQL Server (for the SQL implementation)
- Microsoft Excel or LibreOffice Calc (for the Excel implementation)

### Running the Python Notebook

```bash
# 1. Clone the repository
git clone https://github.com/NeuralNik/ecommerce-customer-purchase-analysis.git
cd ecommerce-customer-purchase-analysis

# 2. Create and activate a virtual environment
python -m venv ecommerce_env

# Windows
ecommerce_env\Scripts\activate

# macOS / Linux
source ecommerce_env/bin/activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Launch Jupyter Notebook
jupyter notebook python-implementation.ipynb
```

### Running the SQL Script

```sql
-- Open MySQL CLI or a GUI tool (MySQL Workbench, DBeaver, etc.)
-- Execute the full script:
SOURCE sqlscript.sql;
```

---

## Technologies Used

| Tool        | Purpose                                  |
| ----------- | ---------------------------------------- |
| **Python**  | Data manipulation & visualization         |
| **Pandas**  | DataFrame operations & aggregations       |
| **Matplotlib** | Chart generation (bar, pie)            |
| **MySQL**   | Relational querying & aggregation         |
| **Excel**   | Spreadsheet-based analytics               |
| **Jupyter** | Interactive notebook environment          |

---

## License

This project is open-source and available under the [MIT License](LICENSE).

---
