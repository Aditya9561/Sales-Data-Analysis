
/*
================================================================
PROJECT: SALES DATA ANALYSIS USING SQL
================================================================

PROJECT OBJECTIVE:
Analyze sales transaction data to identify business
performance trends, customer purchasing behaviour,
product performance, and revenue opportunities.

DATABASE       : sales_analysis
TABLE          : sales
TOTAL RECORDS  : 500
TIME PERIOD    : January 2025 - December 2025

TOOLS:
- MySQL
- MySQL Workbench

SQL CONCEPTS:
- SELECT, GROUP BY, ORDER BY, HAVING
- Aggregate Functions
- CASE WHEN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (LAG, DENSE_RANK, SUM OVER)
- Data Validation

================================================================
*/


-- ==============================================================
-- 01. DATABASE SELECTION
-- ==============================================================

USE sales_analysis;


-- ==============================================================
-- 02. DATASET PREVIEW
-- Business Question: What does the sales dataset look like?
-- ==============================================================

SELECT *
FROM sales
LIMIT 10;


-- ==============================================================
-- 03. OVERALL BUSINESS PERFORMANCE
-- Business Question: What are the key business performance KPIs?
-- ==============================================================

SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT Customer_Name) AS total_customers,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(AVG(Sales), 2) AS average_order_value,
    ROUND(AVG(Discount) * 100, 2)
        AS average_discount_percentage
FROM sales;


-- ==============================================================
-- 04. REGIONAL SALES PERFORMANCE
-- Business Question: Which region generates the highest revenue?
-- ==============================================================

SELECT
    Region,
    COUNT(*) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Region
ORDER BY total_revenue DESC;


-- ==============================================================
-- 05. PRODUCT CATEGORY ANALYSIS
-- Business Question: Which product category performs best?
-- ==============================================================

SELECT
    Category,
    COUNT(*) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Category
ORDER BY total_revenue DESC;


-- ==============================================================
-- 06. PAYMENT METHOD ANALYSIS
-- Business Question: Which payment methods do customers prefer?
-- ==============================================================

SELECT
    Payment_Mode,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM sales),
        2
    ) AS order_percentage
FROM sales
GROUP BY Payment_Mode
ORDER BY total_orders DESC;


-- ==============================================================
-- 07. TOP 10 PRODUCTS BY REVENUE
-- Business Question: Which products generate the most revenue?
-- ==============================================================

SELECT
    Product,
    SUM(Quantity) AS total_quantity_sold,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Product
ORDER BY total_revenue DESC
LIMIT 10;


-- ==============================================================
-- 08. MONTHLY SALES PERFORMANCE
-- Business Question: How does revenue change month by month?
-- ==============================================================

SELECT
    Month,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS monthly_revenue
FROM sales
GROUP BY Month
ORDER BY Month;


-- ==============================================================
-- 09. TOP 10 CUSTOMERS BY REVENUE
-- Business Question: Who are the highest-value customers?
-- ==============================================================

SELECT
    Customer_Name,
    COUNT(*) AS total_orders,
    SUM(Quantity) AS total_quantity,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Customer_Name
ORDER BY total_revenue DESC
LIMIT 10;


-- ==============================================================
-- 10. DISCOUNT ANALYSIS
-- Business Question: How do discount categories relate to sales?
-- ==============================================================

SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.05 THEN 'Low Discount'
        WHEN Discount <= 0.10 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_category,

    COUNT(*) AS total_orders,

    ROUND(AVG(Discount) * 100, 2)
        AS average_discount_percentage,

    ROUND(SUM(Sales), 2) AS total_revenue,

    ROUND(AVG(Sales), 2) AS average_order_value

FROM sales
GROUP BY discount_category
ORDER BY total_revenue DESC;


-- ==============================================================
-- 11. MONTH-OVER-MONTH REVENUE GROWTH
-- Business Question: How much does revenue grow or decline
-- compared with the previous month?
-- SQL Concepts: CTE, LAG(), Window Functions
-- ==============================================================

WITH monthly_sales AS (
    SELECT
        Month,
        SUM(Sales) AS revenue
    FROM sales
    GROUP BY Month
)

SELECT
    Month,
    ROUND(revenue, 2) AS current_revenue,

    ROUND(
        LAG(revenue) OVER (ORDER BY Month),
        2
    ) AS previous_month_revenue,

    ROUND(
        (
            revenue -
            LAG(revenue) OVER (ORDER BY Month)
        ) * 100.0 /
        NULLIF(
            LAG(revenue) OVER (ORDER BY Month),
            0
        ),
        2
    ) AS growth_percentage

FROM monthly_sales
ORDER BY Month;


-- ==============================================================
-- 12. CUSTOMER REVENUE RANKING
-- Business Question: How can customers be ranked by spending?
-- SQL Concepts: CTE, DENSE_RANK()
-- ==============================================================

WITH customer_sales AS (
    SELECT
        Customer_Name,
        COUNT(*) AS total_orders,
        SUM(Sales) AS total_revenue
    FROM sales
    GROUP BY Customer_Name
)

SELECT
    Customer_Name,
    total_orders,
    ROUND(total_revenue, 2) AS total_revenue,

    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS customer_rank

FROM customer_sales
ORDER BY customer_rank
LIMIT 10;


-- ==============================================================
-- 13. BELOW-AVERAGE PRODUCT PERFORMANCE
-- Business Question: Which products generate below-average revenue?
-- SQL Concepts: Subqueries, GROUP BY, HAVING
-- ==============================================================

SELECT
    Product,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Product
HAVING SUM(Sales) < (
    SELECT AVG(product_revenue)
    FROM (
        SELECT
            SUM(Sales) AS product_revenue
        FROM sales
        GROUP BY Product
    ) AS product_totals
)
ORDER BY total_revenue ASC;


-- ==============================================================
-- 14. REGIONAL AND CATEGORY PERFORMANCE
-- Business Question: Which categories perform best in each region?
-- ==============================================================

SELECT
    Region,
    Category,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Region, Category
ORDER BY Region, total_revenue DESC;


-- ==============================================================
-- 15. AVERAGE ORDER VALUE BY REGION
-- Business Question: Where do customers spend the most per order?
-- ==============================================================

SELECT
    Region,
    COUNT(*) AS total_orders,
    ROUND(AVG(Sales), 2) AS average_order_value,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY Region
ORDER BY average_order_value DESC;


-- ==============================================================
-- 16. REPEAT CUSTOMER ANALYSIS
-- Business Question: How many customers make repeat purchases?
-- ==============================================================

WITH customer_orders AS (
    SELECT
        Customer_Name,
        COUNT(*) AS total_orders,
        SUM(Sales) AS total_revenue
    FROM sales
    GROUP BY Customer_Name
)

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN total_orders > 1 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,

    SUM(
        CASE
            WHEN total_orders = 1 THEN 1
            ELSE 0
        END
    ) AS one_time_customers,

    ROUND(
        SUM(
            CASE
                WHEN total_orders > 1 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_percentage

FROM customer_orders;


-- ==============================================================
-- 17. RUNNING MONTHLY REVENUE
-- Business Question: How does cumulative revenue grow over time?
-- SQL Concept: SUM() OVER()
-- ==============================================================

WITH monthly_sales AS (
    SELECT
        Month,
        SUM(Sales) AS monthly_revenue
    FROM sales
    GROUP BY Month
)

SELECT
    Month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,

    ROUND(
        SUM(monthly_revenue) OVER (
            ORDER BY Month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS cumulative_revenue

FROM monthly_sales
ORDER BY Month;


-- ==============================================================
-- 18. SALES BY DAY OF THE WEEK
-- Business Question: Which weekdays generate the most revenue?
-- SQL Concepts: DAYNAME(), DAYOFWEEK()
-- ==============================================================

SELECT
    DAYNAME(Order_Date) AS day_of_week,
    DAYOFWEEK(Order_Date) AS day_number,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_revenue
FROM sales
GROUP BY
    DAYNAME(Order_Date),
    DAYOFWEEK(Order_Date)
ORDER BY day_number;


-- ==============================================================
-- 19. PRODUCT REVENUE CONTRIBUTION
-- Business Question: What percentage of total revenue
-- does each product generate?
-- SQL Concepts: CTE, SUM() OVER()
-- ==============================================================

WITH product_sales AS (
    SELECT
        Product,
        SUM(Quantity) AS total_quantity,
        SUM(Sales) AS total_revenue
    FROM sales
    GROUP BY Product
)

SELECT
    Product,
    total_quantity,
    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        total_revenue * 100.0 /
        SUM(total_revenue) OVER (),
        2
    ) AS revenue_contribution_percentage

FROM product_sales
ORDER BY total_revenue DESC;


-- ==============================================================
-- 20. DATA VALIDATION
-- Business Question: Are there missing, invalid, or
-- incorrectly calculated sales records?
-- ==============================================================

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN Order_ID IS NULL
              OR Order_Date IS NULL
              OR Customer_Name IS NULL
              OR Region IS NULL
              OR Category IS NULL
              OR Product IS NULL
              OR Quantity IS NULL
              OR Unit_Price IS NULL
              OR Discount IS NULL
              OR Sales IS NULL
              OR Payment_Mode IS NULL
              OR Month IS NULL
            THEN 1
            ELSE 0
        END
    ) AS records_with_missing_values,

    SUM(
        CASE
            WHEN Quantity <= 0
              OR Unit_Price < 0
              OR Discount < 0
              OR Discount > 1
              OR Sales < 0
            THEN 1
            ELSE 0
        END
    ) AS records_with_invalid_values,

    SUM(
        CASE
            WHEN Sales IS NOT NULL
             AND Quantity IS NOT NULL
             AND Unit_Price IS NOT NULL
             AND Discount IS NOT NULL
             AND ABS(
                 Sales -
                 (Quantity * Unit_Price * (1 - Discount))
             ) > 0.01
            THEN 1
            ELSE 0
        END
    ) AS records_with_sales_calculation_mismatch

FROM sales;


-- ==============================================================
-- 21. DUPLICATE ORDER ID CHECK
-- Business Question: Are there duplicate order identifiers?
-- ==============================================================

SELECT
    Order_ID,
    COUNT(*) AS duplicate_count
FROM sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;


-- ==============================================================
-- END OF SALES DATA ANALYSIS PROJECT
-- ==============================================================

/*
PROJECT DELIVERABLES:
- Overall business performance KPIs
- Regional and category performance
- Product and customer rankings
- Payment and discount analysis
- Monthly revenue and growth trends
- Repeat customer analysis
- Product revenue contribution
- Data quality validation

NOTE:
Business findings are based on the supplied dataset.
Revenue trends and associations do not independently
establish causation or actual business profitability.
*/
