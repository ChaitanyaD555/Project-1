-- Q1 Get all products with a rating above 4.5
SELECT field1, field2, field7
FROM amazon
WHERE field7 > 4.5;

--Q2 Top 5 most expensive products by actual price
SELECT field1, field2, CAST(REPLACE(REPLACE(field5, '₹', ''), ',', '') AS DECIMAL(10,2)) AS actual_price_num
FROM amazon
ORDER BY actual_price_num DESC
LIMIT 5;

--Q3 Count how many products are in each category
SELECT field3, COUNT(*) AS total_products
FROM amazon
GROUP BY field3
ORDER BY total_products DESC;

--Q4 Show products with a discount percentage greater than 50%
SELECT field1, field2, field6
FROM amazon
WHERE field6 > 0.5
ORDER BY field6 DESC;

--Q5 Find the product with the highest rating count
SELECT field1, field2, CAST(field8 AS UNSIGNED) AS rating_count_num
FROM amazon
ORDER BY rating_count_num DESC
LIMIT 1;

--Q6 Average rating per category
SELECT field3, ROUND(AVG(field7), 2) AS avg_rating
FROM amazon
GROUP BY field3
ORDER BY avg_rating DESC;

--Q7 Products whose name contains the word "Fast"
SELECT field1, field2
FROM amazon
WHERE field2 LIKE '%Fast%';

--Q8 Products sorted by highest discount percentage and then highest rating
SELECT field1, field2, field6, field7
FROM amazon
ORDER BY field6 DESC, field7 DESC;

--Q9 Estimate number of review IDs per product (if review_id is a comma-separated list)
SELECT field1,
       field2,
       (LENGTH(field12) - LENGTH(REPLACE(field12, ',', '')) + 1) AS total_reviews
FROM amazon
ORDER BY total_reviews DESC;

--Q10 Cheapest product in each category (by discounted price)
SELECT field3,
       field2,
       MIN(CAST(REPLACE(REPLACE(field4, '₹', ''), ',', '') AS DECIMAL(10,2))) AS min_discounted_price
FROM amazon
GROUP BY field3;


