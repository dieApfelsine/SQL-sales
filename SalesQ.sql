--Dataset: https://www.kaggle.com/datasets/hassanjameelahmed/store-sales/data
-- Total customers, transactions, and items purchased.
-- Average purchase amount and average item rating.

SELECT count(DISTINCT CustomerID) AS total_customers,
       count (*) AS total_transactions,
	   avg(Amount) AS avg_purchase_amount,
	   avg(ItemRating) AS avg_item_rating
FROM store_sales;	  
 
	   
-- Grouping customers by age group and analyzing average spending.
--Determining which age buys the most in each category.
	   
SELECT Age, Category, avg(Amount) as avg_spending
FROM store_sales
GROUP BY Age, Category;	   

	   
--Checking which seasons have the highest sales per category.
--Identifying seasonal top-selling items.
	   
SELECT Season, Category, sum(Amount) as total_sales
FROM store_sales
GROUP by Season, Category
ORDER by total_sales DESC;


--Measuring how discounts affect purchase amount.

SELECT "DiscountApplied(%)", avg(Amount) as avg_spending
FROM store_sales
GROUP by "DiscountApplied(%)";


--Finding the most popular payment method and its average transaction value.

SELECT PaymentMethod, count(*) as transaction_count, avg(Amount) as avg_amount
FROM store_sales
GROUP by PaymentMethod;


-- Analyzing if customers with previous purchases spend more.

SELECT PreviousPurchases, avg(Amount) as avg_spending
FROM store_sales
GROUP by PreviousPurchases;


-- Selecting the most popular categories with the average rating more than 3.7.

SELECT Category, count(*) as category_count, avg(ItemRating) as avg_rating
FROM store_sales
GROUP by Category
HAVING avg(ItemRating) > 3.7
ORDER by category_count DESC;







   