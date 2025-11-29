-- 1. Create Product Table
CREATE TABLE dim_products (
    Product_ID VARCHAR(50) PRIMARY KEY,
    Category VARCHAR(100),
    Cost_Price DECIMAL(10,2),
    Selling_Price DECIMAL(10,2),
    Supplier_ID VARCHAR(50)
);

-- 2. Create Customer Table
CREATE TABLE dim_customers (
    Customer_ID VARCHAR(50) PRIMARY KEY,
    Customer_Name VARCHAR(150),
    City VARCHAR(100)
);

-- 3. Create Inventory Table
CREATE TABLE fact_inventory (
    Product_ID VARCHAR(50),
    Current_Stock INT,
    Reorder_Level INT,
    Warehouse_Location VARCHAR(100),
    -- Linking to Product Table
    CONSTRAINT fk_inv_product FOREIGN KEY (Product_ID) REFERENCES dim_products(Product_ID)
);

-- 4. Create Sales Table
CREATE TABLE fact_sales (
    Transaction_ID VARCHAR(50) PRIMARY KEY,
    Date DATE,
    Customer_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Quantity INT,
    -- Linking to Customer and Product
    CONSTRAINT fk_sales_cust FOREIGN KEY (Customer_ID) REFERENCES dim_customers(Customer_ID),
    CONSTRAINT fk_sales_prod FOREIGN KEY (Product_ID) REFERENCES dim_products(Product_ID)
);
SELECT * FROM fact_sales LIMIT 10;


1.
-- Query 1: Identify products running low on stock (Reorder Needed)
SELECT 
    p.Product_ID,
    p.Category,
    i.Current_Stock,
    i.Reorder_Level,
    (i.Reorder_Level - i.Current_Stock) AS Units_To_Order -- Extra logic
FROM fact_inventory i
JOIN dim_products p ON i.Product_ID = p.Product_ID
WHERE i.Current_Stock <= i.Reorder_Level
ORDER BY i.Current_Stock ASC;

2.
-- Query 2: Total Revenue and Profit by Category
SELECT 
    p.Category,
    COUNT(s.Transaction_ID) AS Total_Orders,
    SUM(s.Quantity * p.Selling_Price) AS Total_Revenue,
    SUM(s.Quantity * (p.Selling_Price - p.Cost_Price)) AS Total_Profit
FROM fact_sales s
JOIN dim_products p ON s.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Total_Profit DESC;

3.
-- Query 3: City-wise Sales Performance
SELECT 
    c.City,
    COUNT(DISTINCT s.Customer_ID) AS Active_Customers,
    SUM(s.Quantity) AS Total_Units_Sold
FROM fact_sales s
JOIN dim_customers c ON s.Customer_ID = c.Customer_ID
GROUP BY c.City
ORDER BY Total_Units_Sold DESC;

