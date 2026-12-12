# 📊 Sales Data Analysis & Interactive Dashboard

An end-to-end sales data analysis project using **Python, Pandas, MySQL, SQL, Plotly, and Streamlit** to explore sales performance and generate meaningful business insights.

🚀 **Live Dashboard:** [View Sales Analytics Dashboard](https://sales-data-analysis-npsozldfydsasfvtehe2ga.streamlit.app/)

💻 **GitHub Repository:** [Sales Data Analysis](https://github.com/Aditya9561/Sales-Data-Analysis)

## 📌 Project Overview

This project analyzes a sales dataset containing 500 transactions to identify sales trends, customer purchasing patterns, product performance, regional revenue, and payment preferences.

The project includes:
- Data exploration and analysis using Python and Pandas.
- SQL-based sales analysis using MySQL.
- An interactive dashboard developed using Streamlit and Plotly.
- Business insights derived from the dataset.

## 🎯 Project Objectives

- Analyse overall sales performance.
- Compare sales across different regions.
- Identify top-performing products and customers.
- Examine monthly sales trends.
- Analyse payment methods.
- Investigate the relationship between discounts and sales.
- Build an interactive sales analytics dashboard.

## 🛠️ Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | Programming and data analysis |
| Pandas | Data manipulation and analysis |
| MySQL | Database management |
| SQL | Database queries and analysis |
| Plotly Express | Interactive visualizations |
| Streamlit | Dashboard development |
| JupyterLab | Data exploration and analysis |

## 📁 Project Structure

```text
Sales_Data_Analysis/
│
├── data/
│   └── sales_data.csv
│
├── notebooks/
│   └── 01_sales_data_analysis.ipynb
│
├── dashboard/
│   ├── app.py
│   ├── sales_by_region.png
│   ├── sales_by_product.png
│   ├── monthly_sales_trend.png
│   └── payment_mode_distribution.png
│
└── README.md
```

## 📊 Dashboard Features

The interactive Streamlit dashboard provides:

- **Business KPIs:** Total Revenue, Total Orders, Units Sold, and Average Order Value.
- **Interactive Filters:** Region, Product Category, Payment Mode, and Date Range.
- **Regional Analysis:** Compare revenue across regions.
- **Category Analysis:** Explore sales by product category.
- **Monthly Trends:** Track monthly sales performance.
- **Product Analysis:** Identify top products by revenue and quantity sold.
- **Customer Analysis:** Identify the top 10 customers by sales.
- **Payment Analysis:** Explore sales distribution by payment mode.
- **Discount Analysis:** Compare average order sales across discount levels.
- **Data Export:** Download filtered transaction records as CSV.

## 📈 Key Findings

Based on the sample dataset:

| Metric | Result |
|---|---:|
| Total Sales Revenue | ₹12,640,198 |
| Total Records Analysed | 500 |
| Total Quantity Sold | 1,532 |
| Average Sales per Order | ₹25,280.40 |
| Highest-Revenue Region | South |
| Highest-Revenue Category | Electronics |
| Highest-Revenue Product | Laptop |
| Highest-Sales Month | May 2025 |
| Most-Used Payment Method by Orders | Cash (110 orders) |
| Highest-Revenue Payment Method | UPI |

## 📉 Visualizations

### 1. Total Sales by Region

![Sales by Region](dashboard/sales_by_region.png)

### 2. Total Sales by Product

![Sales by Product](dashboard/sales_by_product.png)

### 3. Monthly Sales Trend

![Monthly Sales Trend](dashboard/monthly_sales_trend.png)

### 4. Orders by Payment Mode

![Payment Mode Distribution](dashboard/payment_mode_distribution.png)

## ⚙️ Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/Aditya9561/Sales-Data-Analysis.git
```

### 2. Navigate to the project folder

```bash
cd Sales_Data_Analysis
```

### 3. Install required libraries

```bash
pip install pandas streamlit plotly
```

### 4. Run the Streamlit dashboard

```bash
streamlit run dashboard/app.py
```

The dashboard will open in your web browser.

## 📌 Current Project Status

- [x] Python data analysis
- [x] SQL analysis
- [x] Data visualizations
- [x] Interactive Streamlit dashboard
- [x] Dashboard filters and KPIs
- [x] CSV data download
- [ ] GitHub project documentation and publishing
- [ ] Dashboard deployment

## 🚀 Future Improvements

- Deploy the dashboard online.
- Add more advanced business analytics.
- Improve dashboard functionality and user experience.
- Explore additional datasets and analytical techniques.

## 👨‍💻 Author

**Aditya Baviskar**

