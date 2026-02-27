-- Checking For Vulnerablities --
select * from a_sales;
UPDATE a_sales
SET order_date = str_to_date(order_date, '%Y-%m-%d');
select * from a_sales;
with cte as(
select * ,row_number()over(partition by order_id,order_date,product_id,product_category,price,discount_percent,quantity_sold,customer_region,payment_method,rating order by order_id) as rn
from a_sales)
select * from cte where rn=2;-- no duplicates found --
-- NULL VALUE CHECK --
SELECT
COUNT(*) AS total_rows,

SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_nulls,
SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS order_date_nulls,
SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id_nulls,
SUM(CASE WHEN product_category IS NULL THEN 1 ELSE 0 END) AS product_category_nulls,
SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS price_nulls,
SUM(CASE WHEN discount_percent IS NULL THEN 1 ELSE 0 END) AS discount_nulls,
SUM(CASE WHEN quantity_sold IS NULL THEN 1 ELSE 0 END) AS quantity_nulls,
SUM(CASE WHEN customer_region IS NULL THEN 1 ELSE 0 END) AS region_nulls,
SUM(CASE WHEN payment_method IS NULL THEN 1 ELSE 0 END) AS payment_nulls,
SUM(CASE WHEN rating IS NULL THEN 1 ELSE 0 END) AS rating_nulls

FROM a_sales; -- no nulls found
-- CHECK FOR BLANK --
SELECT
SUM(CASE WHEN TRIM(product_category) = '' THEN 1 ELSE 0 END) AS product_category_blanks,
SUM(CASE WHEN TRIM(customer_region) = '' THEN 1 ELSE 0 END) AS region_blanks,
SUM(CASE WHEN TRIM(payment_method) = '' THEN 1 ELSE 0 END) AS payment_blanks
FROM a_sales;
-- no blanks found --
-- Verdict : Data is CLEAN --