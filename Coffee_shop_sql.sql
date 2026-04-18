#Finding the Total sales
SELECT 
SUM(unit_price * transaction_qty) AS total_sales
FROM coffee_shop_sales;

#Finding the Total sales for a particular month
SELECT 
SUM(unit_price * transaction_qty) AS total_sales
FROM coffee_shop_sales
WHERE MONTH(transaction_date) = 3;

#Finding Total Orders
SELECT 
COUNT(transaction_id) AS total_orders
FROM coffee_shop_sales;

#Finding Total order for a particular month
SELECT 
COUNT(transaction_id) AS total_orders
FROM coffee_shop_sales
WHERE MONTH(transaction_date) = 2;

#Total Quantity Sold
SELECT 
SUM(transaction_qty) AS total_quantity_sold
FROM coffee_shop_sales;

#Total Quantity sold for a particular month
SELECT 
SUM(transaction_qty) AS total_quantity_sold
FROM coffee_shop_sales
WHERE MONTH(transaction_date) = 5;

#Sales by month
SELECT 
MONTH(transaction_date) AS month,
SUM(unit_price * transaction_qty) AS total_sales
FROM coffee_shop_sales
GROUP BY MONTH(transaction_date)
ORDER BY month;

#Sales by Product Category
SELECT 
product_category,
SUM(unit_price * transaction_qty) AS total_sales
FROM coffee_shop_sales
GROUP BY product_category
ORDER BY total_sales DESC;

#Sales by Store Location
SELECT 
store_location,
SUM(unit_price * transaction_qty) AS total_sales
FROM coffee_shop_sales
GROUP BY store_location
ORDER BY total_sales DESC;

#Daily Sales Trend
SELECT 
DAY(transaction_date) AS day,
SUM(unit_price * transaction_qty) AS total_sales
FROM coffee_shop_sales
GROUP BY DAY(transaction_date)
ORDER BY day;

Month-over-Month Sales Growth

SELECT 
    MONTH(transaction_date) AS month,
    SUM(unit_price * transaction_qty) AS total_sales,
    LAG(SUM(unit_price * transaction_qty)) OVER (ORDER BY MONTH(transaction_date)) AS prev_month_sales,
    ROUND(
        (SUM(unit_price * transaction_qty) - LAG(SUM(unit_price * transaction_qty)) OVER (ORDER BY MONTH(transaction_date))) 
        / LAG(SUM(unit_price * transaction_qty)) OVER (ORDER BY MONTH(transaction_date)) * 100, 2
    ) AS growth_pct
FROM coffee_shop_sales
GROUP BY MONTH(transaction_date)
ORDER BY month;
