
# Sales Data Analysis & Interactive Dashboard

An end-to-end sales analytics project using Python, Pandas, MySQL, SQL, Plotly, and Streamlit to analyse sales performance, discover business trends, and generate actionable insights.

**Live Dashboard:** https://sales-data-analysis-npsozldfydsasfvtehe2ga.streamlit.app/

**GitHub Repository:** https://github.com/Aditya9561/Sales-Data-Analysis

---

## 1. Project Overview

This project analyses a sample sales dataset containing 500 transactions to understand business performance across regions, product categories, customers, payment methods, and time periods.

The project combines Python-based data analysis, SQL querying, and an interactive dashboard to demonstrate an end-to-end data analytics workflow.

### Project Components

- Exploratory Data Analysis using Python and Pandas.
- Database analysis using MySQL and SQL.
- Interactive dashboard using Streamlit and Plotly.
- Business insights and data validation.
- Visual representation of important sales metrics.

## 2. Project Objectives

- Analyse overall sales performance.
- Identify high-performing regions and product categories.
- Discover top-performing products and customers.
- Examine monthly sales trends and growth.
- Analyse customer payment preferences.
- Evaluate sales performance across discount levels.
- Validate dataset quality.
- Present findings through an interactive dashboard.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Programming and data analysis |
| Pandas | Data manipulation and analysis |
| MySQL | Database management |
| SQL | Business queries and data analysis |
| Plotly | Interactive visualisations |
| Streamlit | Interactive dashboard |
| Jupyter Notebook | Exploratory data analysis |
| Git and GitHub | Version control and project publishing |

## 4. Project Structure

```text
Sales_Data_Analysis/
│
├── dashboard/
│   ├── app.py
│   ├── monthly_sales_trend.png
│   ├── payment_mode_distribution.png
│   ├── sales_by_product.png
│   └── sales_by_region.png
│
├── data/
│   └── sales_data.csv
│
├── notebooks/
│   └── 01_sales_data_analysis.ipynb
│
├── .gitignore
├── project_insights.txt
├── README.md
├── requirements.txt
└── sales_analysis.sql
```

## 5. Dataset Description

The project uses a sample sales dataset containing 500 records and 12 columns.

| Column | Description |
|---|---|
| Order_ID | Unique order identifier |
| Order_Date | Date of transaction |
| Customer_Name | Customer identifier |
| Region | Sales region |
| Category | Product category |
| Product | Product name |
| Quantity | Units purchased |
| Unit_Price | Price per unit |
| Discount | Discount percentage |
| Sales | Final sales amount |
| Payment_Mode | Payment method |
| Month | Month of transaction |

The dataset is intended for analytical and educational purposes.

## 6. Python Analysis

Python and Pandas were used to:

- Explore dataset structure and characteristics.
- Calculate business performance metrics.
- Analyse regional and category-wise sales.
- Identify top products and customers.
- Examine monthly sales patterns.
- Study payment methods and discount levels.
- Generate visualisations for business analysis.

The complete exploratory analysis is available in:

`notebooks/01_sales_data_analysis.ipynb`

## 7. SQL Analysis Using MySQL

MySQL was used to perform structured sales analysis and extract business insights.

The SQL script contains 21 analytical sections covering:

- Dataset exploration and overall business KPIs.
- Regional and category-wise sales performance.
- Payment method analysis.
- Top products and customers by revenue.
- Monthly sales performance.
- Discount-level analysis.
- Month-over-month revenue growth.
- Customer revenue ranking.
- Below-average product performance.
- Regional and category comparisons.
- Average order value by region.
- Repeat customer analysis.
- Monthly cumulative revenue.
- Day-of-week sales analysis.
- Product revenue contribution.
- Data quality validation.
- Duplicate order identification.

### SQL Concepts Demonstrated

- SELECT and WHERE
- Aggregate functions
- GROUP BY and ORDER BY
- CASE WHEN
- Common Table Expressions (CTEs)
- Subqueries
- LAG()
- DENSE_RANK()
- Window functions
- SUM() OVER()
- Data validation queries

SQL source file:

`sales_analysis.sql`

### Data Validation Results

The validation queries checked the following conditions:

| Validation Metric | Result |
|---|---:|
| Total records | 500 |
| Records with missing values | 0 |
| Records with invalid values | 0 |
| Sales calculation mismatches | 0 |
| Duplicate Order_ID records | 0 |

All 500 records passed the implemented validation checks.

## 8. Interactive Dashboard Features

The Streamlit dashboard provides:

- **Business KPIs:** Total revenue, total orders, units sold, and average order value.
- **Interactive Filters:** Region, category, product, and time period.
- **Regional Analysis:** Compare revenue across regions.
- **Category Analysis:** Explore product category performance.
- **Monthly Trends:** Track sales performance over time.
- **Product Analysis:** Identify top products by revenue and quantity.
- **Customer Analysis:** Explore top customers by sales.
- **Payment Analysis:** Compare payment methods.
- **Discount Analysis:** Examine sales across discount levels.
- **Data Export:** Download filtered transaction records as CSV.

## 9. Key Business Findings

Based on the sample dataset:

| Metric | Result |
|---|---:|
| Total Sales Revenue | ₹12,640,198 |
| Total Transactions | 500 |
| Total Quantity Sold | 1,532 |
| Average Order Value | ₹25,280.40 |
| Highest-Revenue Region | South |
| Highest-Revenue Category | Electronics |
| Highest-Revenue Product | Laptop |
| Highest-Sales Month | May 2025 |
| Most Orders by Payment Mode | Cash (110) |
| Highest-Revenue Payment Mode | UPI |

### Additional Observations

- South generated the highest regional revenue.
- Electronics was the leading category by revenue.
- Laptops generated the highest product revenue.
- May recorded the highest monthly revenue.
- Cash had the highest number of transactions, while UPI generated the highest payment-mode revenue.

These findings describe the sample dataset and should not be interpreted as real-world market statistics.

## 10. Dashboard Visualisations

### Sales by Region

![Sales by Region](dashboard/sales_by_region.png)

### Sales by Product

![Sales by Product](dashboard/sales_by_product.png)

### Monthly Sales Trend

![Monthly Sales Trend](dashboard/monthly_sales_trend.png)

### Payment Mode Distribution

![Payment Mode Distribution](dashboard/payment_mode_distribution.png)

## 11. Installation and Setup

### Prerequisites

- Python installed.
- MySQL Server and MySQL Workbench for SQL analysis.
- Git (optional, for cloning the repository).

### Step 1: Clone the repository

```bash
git clone https://github.com/Aditya9561/Sales-Data-Analysis.git
```

### Step 2: Navigate to the project directory

```bash
cd Sales-Data-Analysis
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Run the dashboard

```bash
streamlit run dashboard/app.py
```

The dashboard will open in your browser.

### Step 5: Run the SQL analysis

1. Start MySQL Server and open MySQL Workbench.
2. Create a database named `sales_analysis`.
3. Import `data/sales_data.csv` into a table named `sales`.
4. Ensure the imported table columns match the SQL script.
5. Open `sales_analysis.sql` in MySQL Workbench.
6. Execute the SQL statements to perform the analysis.

## 12. Project Status

- [x] Dataset preparation
- [x] Exploratory Data Analysis
- [x] Python-based analysis
- [x] SQL-based analysis
- [x] Data validation
- [x] Data visualisations
- [x] Interactive Streamlit dashboard
- [x] Dashboard deployment
- [x] Project documentation

## 13. Future Improvements

- Add predictive sales forecasting.
- Explore customer segmentation.
- Develop machine learning-based sales prediction.
- Improve dashboard design and analytical capabilities.
- Automate data ingestion and reporting.

## 14. Author

**Aditya Baviskar**

B.Tech - Artificial Intelligence and Data Science

GitHub: https://github.com/Aditya9561

---

If you find this project useful, feel free to explore the repository and the live dashboard.
