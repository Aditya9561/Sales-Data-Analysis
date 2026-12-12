
import streamlit as st
import pandas as pd
import plotly.express as px
from pathlib import Path

# =====================================
# 1. PAGE CONFIGURATION
# =====================================

st.set_page_config(
    page_title="Sales Analytics | Business Dashboard",
    page_icon="📊",
    layout="wide",
    initial_sidebar_state="expanded"
)

# =====================================
# 2. LOAD DATASET
# =====================================

project_folder = Path(__file__).resolve().parents[1]
data_path = project_folder / "data" / "sales_data.csv"

df = pd.read_csv(data_path)

df["Order_Date"] = pd.to_datetime(df["Order_Date"])


# =====================================
# PROFESSIONAL CHART THEME
# =====================================

def style_chart(fig):
    fig.update_layout(
        template="plotly_white",
        font=dict(
            family="Arial",
            size=13,
            color="#263238"
        ),
        title_font=dict(
            size=19,
            color="#172B4D"
        ),
        margin=dict(
            l=30,
            r=30,
            t=65,
            b=40
        ),
        hoverlabel=dict(
            bgcolor="white",
            font_size=13
        )
    )

    return fig


# =====================================
# 3. DASHBOARD TITLE
# =====================================

st.title("📊 Sales Analytics Dashboard")

st.markdown(
    """
    **Business Intelligence & Performance Overview**

    Explore revenue, customer behaviour, product performance
    and regional sales using interactive analytics.
    """
)

st.divider()


# =====================================
# 4. DASHBOARD FILTERS
# =====================================

st.sidebar.header("Dashboard Filters")

# Region Filter
selected_region = st.sidebar.multiselect(
    "Select Region",
    options=sorted(df["Region"].unique()),
    default=sorted(df["Region"].unique())
)

if not selected_region:
    st.warning("Please select at least one region.")
    st.stop()

df = df[df["Region"].isin(selected_region)]

# Category Filter
selected_category = st.sidebar.multiselect(
    "Select Product Category",
    options=sorted(df["Category"].unique()),
    default=sorted(df["Category"].unique())
)

if not selected_category:
    st.warning("Please select at least one product category.")
    st.stop()

df = df[df["Category"].isin(selected_category)]

# Payment Mode Filter
selected_payment = st.sidebar.multiselect(
    "Select Payment Mode",
    options=sorted(df["Payment_Mode"].unique()),
    default=sorted(df["Payment_Mode"].unique())
)

if not selected_payment:
    st.warning("Please select at least one payment mode.")
    st.stop()

df = df[df["Payment_Mode"].isin(selected_payment)]

# Check for empty data before date selection
if df.empty:
    st.warning("No records match your selected filters.")
    st.stop()

# Date Range Filter
st.sidebar.subheader("Date Range")

start_date = st.sidebar.date_input(
    "Start Date",
    value=df["Order_Date"].min().date(),
    min_value=df["Order_Date"].min().date(),
    max_value=df["Order_Date"].max().date()
)

end_date = st.sidebar.date_input(
    "End Date",
    value=df["Order_Date"].max().date(),
    min_value=df["Order_Date"].min().date(),
    max_value=df["Order_Date"].max().date()
)

if start_date > end_date:
    st.warning("Start date cannot be after end date.")
    st.stop()

df = df[
    (df["Order_Date"].dt.date >= start_date) &
    (df["Order_Date"].dt.date <= end_date)
]

if df.empty:
    st.warning(
        "No sales records found for this date range. "
        "Please change your filters."
    )
    st.stop()


# =====================================
# 5. KEY PERFORMANCE INDICATORS
# =====================================

st.subheader("Business Overview")

total_sales = df["Sales"].sum()
total_orders = df["Order_ID"].nunique()
total_quantity = df["Quantity"].sum()
average_order_value = total_sales / total_orders

col1, col2, col3, col4 = st.columns(4)

col1.metric(
    "💰 Total Revenue",
    f"₹{total_sales:,.0f}"
)

col2.metric(
    "📦 Total Orders",
    f"{total_orders:,}"
)

col3.metric(
    "🛒 Units Sold",
    f"{total_quantity:,}"
)

col4.metric(
    "📈 Average Order Value",
    f"₹{average_order_value:,.0f}"
)

st.divider()


# =====================================
# 6. SALES BY REGION
# =====================================

st.subheader("Sales by Region")

region_sales = (
    df.groupby("Region")["Sales"]
    .sum()
    .reset_index()
)

fig1 = px.bar(
    region_sales,
    x="Region",
    y="Sales",
    title="Total Sales by Region",
    text_auto=".2s"
)

style_chart(fig1)
st.plotly_chart(fig1, use_container_width=True)


# =====================================
# 7. SALES BY CATEGORY
# =====================================

st.subheader("Sales by Category")

category_sales = (
    df.groupby("Category")["Sales"]
    .sum()
    .reset_index()
)

fig2 = px.bar(
    category_sales,
    x="Category",
    y="Sales",
    title="Total Sales by Category",
    color="Category",
    text_auto=".2s"
)

style_chart(fig2)
st.plotly_chart(fig2, use_container_width=True)


# =====================================
# 8. MONTHLY SALES TREND
# =====================================

st.subheader("Monthly Sales Trend")

monthly_sales = (
    df.groupby("Month")["Sales"]
    .sum()
    .reset_index()
    .sort_values("Month")
)

fig3 = px.line(
    monthly_sales,
    x="Month",
    y="Sales",
    title="Monthly Sales Performance",
    markers=True
)

style_chart(fig3)
st.plotly_chart(fig3, use_container_width=True)


# =====================================
# 9. TOP 10 PRODUCTS BY SALES
# =====================================

st.subheader("Top 10 Products by Sales")

product_sales = (
    df.groupby("Product")["Sales"]
    .sum()
    .reset_index()
    .sort_values("Sales", ascending=False)
    .head(10)
)

fig4 = px.bar(
    product_sales,
    x="Sales",
    y="Product",
    orientation="h",
    title="Top 10 Products by Revenue",
    color="Sales",
    text_auto=".2s"
)

style_chart(fig4)
st.plotly_chart(fig4, use_container_width=True)


# =====================================
# 10. SALES BY PAYMENT MODE
# =====================================

st.subheader("Sales by Payment Mode")

payment_sales = (
    df.groupby("Payment_Mode")["Sales"]
    .sum()
    .reset_index()
    .sort_values("Sales", ascending=False)
)

fig5 = px.pie(
    payment_sales,
    names="Payment_Mode",
    values="Sales",
    title="Sales Distribution by Payment Mode",
    hole=0.4
)

style_chart(fig5)
st.plotly_chart(fig5, use_container_width=True)


# =====================================
# 11. QUANTITY SOLD BY PRODUCT
# =====================================

st.subheader("Quantity Sold by Product")

product_quantity = (
    df.groupby("Product")["Quantity"]
    .sum()
    .reset_index()
    .sort_values("Quantity", ascending=False)
)

fig6 = px.bar(
    product_quantity,
    x="Product",
    y="Quantity",
    title="Total Quantity Sold by Product",
    color="Quantity",
    text_auto=True
)

style_chart(fig6)
st.plotly_chart(fig6, use_container_width=True)


# =====================================
# 12. TOP 10 CUSTOMERS BY SALES
# =====================================

st.subheader("Top 10 Customers by Sales")

customer_sales = (
    df.groupby("Customer_Name")["Sales"]
    .sum()
    .reset_index()
    .sort_values("Sales", ascending=False)
    .head(10)
)

fig7 = px.bar(
    customer_sales,
    x="Sales",
    y="Customer_Name",
    orientation="h",
    title="Top 10 Customers by Revenue",
    color="Sales",
    text_auto=".2s"
)

style_chart(fig7)
st.plotly_chart(fig7, use_container_width=True)


# =====================================
# 13. DISCOUNT ANALYSIS
# =====================================

st.subheader("Average Sales by Discount")

discount_sales = (
    df.groupby("Discount")["Sales"]
    .mean()
    .reset_index()
)

discount_sales["Discount"] = (
    (discount_sales["Discount"] * 100)
    .round()
    .astype(int)
    .astype(str) + "%"
)

fig8 = px.bar(
    discount_sales,
    x="Discount",
    y="Sales",
    title="Average Order Sales by Discount Level",
    color="Discount",
    text_auto=".2s"
)

style_chart(fig8)
st.plotly_chart(fig8, use_container_width=True)


# =====================================
# 14. DETAILED SALES DATA
# =====================================

st.subheader("Detailed Sales Transactions")

st.dataframe(
    df,
    use_container_width=True,
    hide_index=True
)


# =====================================
# 15. DOWNLOAD FILTERED DATA
# =====================================

st.subheader("Download Sales Data")

csv_data = df.to_csv(index=False).encode("utf-8")

st.download_button(
    label="Download Filtered Data as CSV",
    data=csv_data,
    file_name="filtered_sales_data.csv",
    mime="text/csv"
)
