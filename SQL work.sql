-- Opening Database
USE internship

-- Creating Tables
CREATE TABLE dbo.orders(
	id			  INT PRIMARY KEY,
	order_id	 VARCHAR(50),
	order_date	 DATE,
	customer_id	 VARCHAR(50),
	category	 VARCHAR(50),
	sub_category VARCHAR(50),
	sales		 DECIMAL(10,2),
	quantity	 INT,
	discount	 DECIMAL(10,2),
	profit		 DECIMAL(10,2)
)

CREATE TABLE dbo.customer(
	id			  INT PRIMARY KEY,
	customer_id	  VARCHAR(50),
	customer_name VARCHAR(50),
	segment		  VARCHAR(50),
	region		  VARCHAR(50),
)

-- Inserting Data
BULK INSERT dbo.orders
FROM 'C:\Users\Urooj\Desktop\Internship\Task 2\Order dataset.csv'
WITH (
    FIELDTERMINATOR = ',',    
    ROWTERMINATOR = '\n',     
    FIRSTROW = 2, 
	TABLOCK
);

BULK INSERT dbo.customer
FROM 'C:\Users\Urooj\Desktop\Internship\Task 2\Customer dataset.csv'
WITH (
    FIELDTERMINATOR = ',',    
    ROWTERMINATOR = '\n',     
    FIRSTROW = 2, 
	TABLOCK
);
ALTER TABLE dbo.orders
ADD ID INT IDENTITY(1,1) PRIMARY KEY;

-- Join Operation
SELECT
o.order_id,
o.order_date,
c.customer_name,
c.region,
o.category,
o.sub_category,
o.sales,
o.profit
FROM dbo.orders o
INNER JOIN dbo.customer c
ON o.id= c.id

-- EDA Tasks

-- Total Sales By Region
SELECT 
	c.region,
	SUM(o.sales) AS total_sales
FROM dbo.orders o
JOIN dbo.customer c
ON o.id=c.id
GROUP BY c.region

-- Profit Margin by Category
SELECT 
	c.region,
	SUM(o.profit)/SUM(o.sales) AS profit_margin
FROM dbo.orders o
JOIN dbo.customer c
ON o.id=c.id
GROUP BY c.region

-- Monthly Sales Trend
SELECT 
	MONTH(order_date) AS Month,
	SUM(sales) AS Total_Sales
FROM dbo.orders 
GROUP BY MONTH(order_date)
ORDER BY MONTH(order_date)

-- Top 5 Customer by Revenue
SELECT TOP 5
	c.customer_id,
	c.customer_name,
	SUM(o.sales) AS Total_Sales
FROM dbo.orders o
JOIN dbo.customer c
ON o.id=c.id
GROUP BY c.customer_id,
c.customer_name
ORDER BY SUM(o.sales) DESC
