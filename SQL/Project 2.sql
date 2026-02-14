CREATE DATABASE Project2;
USE Project2;

SELECT 
    *
FROM
    Fact_Orders;

SELECT 
    *
FROM
    dim_products;
    
SELECT 
    *
FROM
    dim_customers;
    
SELECT 
    `Order ID`, `Order Date`, Sales, Profit
FROM
    Fact_Orders;

SELECT 
    Quantity, Discount, `Product ID`, `Ship Mode`
FROM
    Fact_Orders;
  
SELECT 
    Segment, Country, State, Region
FROM
    dim_customers;
    
 
SELECT DISTINCT
    Category
FROM
    Dim_Products;
   
SELECT DISTINCT
    Segment
FROM
    dim_customers;
    
SELECT 
    *
FROM
    Dim_Customers
LIMIT 10;

SELECT 
    *
FROM
    Fact_Orders
WHERE
    Sales > 1000;

SELECT 
    *
FROM
    Dim_Customers
WHERE
    Region = 'West';

SELECT 
    *
FROM
    Dim_Customers
WHERE
    Region = 'East';

SELECT 
    *
FROM
    Fact_Orders
WHERE
    `Order Date` BETWEEN '18/10/2015' AND '26/11/2015';

SELECT 
    *
FROM
    Dim_Customers
WHERE
    City IN ('New York City' , 'Los Angeles');

SELECT 
    `Order ID`, Sales
FROM
    Fact_Orders
ORDER BY Sales DESC;

SELECT 
    COUNT(*) AS Total_Orders
FROM
    Fact_Orders;


SELECT 
    SUM(Sales) AS Total_Sales
FROM
    Fact_Orders;

SELECT 
    AVG(Profit) AS Avg_Profit
FROM
    Fact_Orders;

SELECT 
    Category, SUM(Sales) AS Total_Sales
FROM
    Fact_Orders,
    dim_products
GROUP BY Category;

SELECT 
    Sub_Category, SUM(Profit) AS Total_Profit
FROM
    Fact_Orders,
    dim_products
GROUP BY `Sub-Category`;


SELECT 
    Category, SUM(Sales) AS Total_Sales
FROM
    Fact_Orders,
    dim_products
GROUP BY Category
HAVING SUM(Sales) > 500000;

SELECT 
    o.`Order ID`, c.`Customer Name`, o.Sales
FROM
    Fact_Orders o
        JOIN
    Dim_Customers c ON o.`Customer ID` = c.`ï»¿Customer ID`;
    
SELECT 
    o.`Order ID`, p.Category, o.Sales, o.Profit
FROM
    Fact_Orders o
        JOIN
    Dim_Products p ON o.`Product ID` = p.`ï»¿Product ID`;
    
SELECT 
    o.`Order ID`, c.Region, p.Category, o.Sales, o.Profit
FROM
    Fact_Orders o
        JOIN
    Dim_Customers c ON o.`Customer ID` = c.`ï»¿Customer ID`
        JOIN
    Dim_Products p ON o.`Product ID` = p.`ï»¿Product ID`;
    
SELECT 
    c.`Customer Name`, SUM(o.Sales) AS Total_Sales
FROM
    Fact_Orders o
        JOIN
    Dim_Customers c ON o.`Customer ID`= c.`ï»¿Customer ID`
GROUP BY c.`Customer Name`
ORDER BY Total_Sales DESC
LIMIT 5;

SELECT 
    c.Region, SUM(o.Profit) AS Total_Profit
FROM
    Fact_Orders o
        JOIN
    Dim_Customers c ON o.`Customer ID` = c.ï»¿Customer ID
GROUP BY c.Region
ORDER BY Total_Profit ASC

SELECT 
    p.Category, AVG(o.Discount) AS Avg_Discount
FROM
    Fact_Orders o
        JOIN
    Dim_Products p ON o.`Product ID` = p.ï»¿Product ID
GROUP BY p.Category

SELECT 
    *
FROM
    Fact_Orders
WHERE
    Discount > 0;

SELECT 
    *
FROM
    Fact_Orders
WHERE
    Discount = 0;

SELECT 
    `Order ID`, Sales, Profit
FROM
    Fact_Orders
WHERE
    Profit < 0;

SELECT 
    *
FROM
    Fact_Orders
WHERE
    Quantity >= 10;

SELECT 
    AVG(Sales) AS Avg_Order_Value
FROM
    Fact_Orders;










   
    
    
















    
    
    