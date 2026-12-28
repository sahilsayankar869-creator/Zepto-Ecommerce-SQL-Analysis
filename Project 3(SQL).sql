DROP TABLE IF EXISTS Zepto_tb;
CREATE TABLE Zepto_tb
(
	sku_id	SERIAL PRIMARY KEY,
	Category	VARCHAR(100),	
	name	VARCHAR(120) NOT NULL,
	mrp		NUMERIC(8,2),
	discountPercent		NUMERIC(5,2),
	availableQuantity	INT,
	discountedSellingPrice	NUMERIC(8,2),
	weightInGms	INT,
	outOfStock	BOOLEAN,
	quantity	INT
);
SELECT * FROM Zepto_tb

COPY Zepto_tb(Category,name,mrp,discountPercent,availableQuantity,discountedSellingPrice,weightInGms,outOfStock,quantity)
FROM 'D:\zepto_v2.csv'
DELIMITER ','
CSV HEADER;

SELECT COUNT(*)FROM Zepto_tb;

SELECT * FROM Zepto_tb
LIMIT 10;

SELECT * FROM Zepto_tb
WHERE Category IS NULL;

SELECT * FROM Zepto_tb
WHERE name IS NULL
OR Category IS NULL
OR mrp IS NULL
OR discountPercent IS NULL
OR availableQuantity IS NULL	
OR discountedSellingPrice IS NULL	
OR weightInGms IS NULL	
OR outOfStock IS NULL	
OR quantity IS NULL;

SELECT DISTINCT Category FROM Zepto_tb
ORDER BY Category;

SELECT outofstock, COUNT(sku_id)
FROM Zepto_tb
GROUP BY outofstock;

SELECT * FROM Zepto_tb

SELECT name AS"Product Name", COUNT(sku_id) AS "Number of SKU"
FROM Zepto_tb
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

SELECT * FROM Zepto_tb
WHERE mrp = 0 OR discountedsellingprice = 0;

DELETE  FROM Zepto_tb
WHERE mrp = 0 OR discountedsellingprice = 0;

SELECT name, discountpercent
FROM Zepto_tb
ORDER BY discountpercent DESC
LIMIT 10;

SELECT DISTINCT name, mrp
FROM Zepto_tb
WHERE outofstock = TRUE AND mrp > 250
ORDER BY mrp DESC; 

UPDATE Zepto_tb
SET mrp = mrp/100,
discountedsellingprice = discountedsellingprice/100;

SELECT Category, SUM(availablequantity * discountedsellingprice) AS "Total Revenue"
FROM Zepto_tb
GROUP BY Category
ORDER BY "Total Revenue" DESC;

SELECT name, mrp, discountpercent FROM Zepto_tb
WHERE mrp > 500 AND discountpercent < 10
ORDER BY mrp DESC, discountpercent DESC;

SELECT Category, ROUND(AVG(discountpercent),2) AS "Avg Discount"
FROM Zepto_tb
GROUP BY Category
ORDER BY "Avg Discount" DESC
LIMIT 5;

SELECT name, weightingms, discountedsellingprice,
ROUND(discountedsellingprice/weightingms, 2) AS "Price Per gms"
FROM Zepto_tb
WHERE weightingms > 100
ORDER BY "Price Per gms" DESC;

SELECT name, weightingms,
CASE
	WHEN weightingms < 1000 THEN 'LOW'
	WHEN weightingms < 5000 THEN 'MEDIUM'
	ELSE 'BULK'
END AS "Weight Category"
FROM Zepto_tb

SELECT Category, SUM(weightingms * availablequantity) AS "Total Inventory Weight"
FROM Zepto_tb
GROUP BY Category
ORDER BY "Total Inventory Weight";
















