Select * from a_sales;
-- Final_price of each product --
SELECT *,
ROUND((price - (price * discount_percent / 100)),2) AS final_price
FROM a_sales;
ALTER TABLE a_sales
ADD COLUMN final_price DECIMAL(10,2);
update a_sales
set final_price=ROUND((price - (price * discount_percent / 100)),2) ;
-- Checking Revenue for each product--
select *,final_price *quantity_sold as Revenue from a_sales order by Revenue desc;
ALTER TABLE a_sales
ADD COLUMN Revenue DECIMAL(10,2);
update a_sales
set Revenue=final_price *quantity_sold;

-- Average Revenue for each category --
with cte as(
select product_category,ROUND((AVG(Revenue)),2) as Average_revenue
from a_sales
group by product_category
)
select rank()over(order by Average_revenue desc) as Ranking,product_category,Average_revenue
from cte;
-- Verdict: Most of the average revenue is gained by home & kitchen appliances --


-- Total Revenue by product category --
with cte as(
select product_category,SUM(Revenue) as  Total_Revenue
from a_sales
group by product_category
)
select rank()over(order by Total_revenue desc) as Ranking,product_category,Total_revenue
from cte;
-- Verdict: Beauty Products is the major Revenue puller for amazon --



-- Total Revenue by Each Region --
select customer_region,SUM(Revenue) as Total_Revenue
from a_sales
group by customer_region
ORDER BY Total_revenue desc;
with region as (
select customer_region,product_category,SUM(Revenue) as Total_Revenue
from a_sales
group by customer_region,product_category
),reg as (
select  rank() over(partition by customer_region order by Total_Revenue desc) as Ranking,Customer_region, Product_category,Total_Revenue
from region)
select Ranking,Customer_region, Product_category,Total_Revenue
from reg
where Ranking=1
order by Total_Revenue desc;
-- Verdict : Middle East is producing highest revenue and books are having higher sale rate --




-- Seasonal Sales --
alter table a_Sales
add column sales_season varchar(20);
UPDATE a_sales
SET sales_season =
CASE
WHEN DATE_FORMAT(order_date,'%m-%d') BETWEEN '09-15' AND '12-31' THEN 'Festive'
WHEN DATE_FORMAT(order_date,'%m-%d') BETWEEN '03-01' AND '06-15' THEN 'Summer'
WHEN DATE_FORMAT(order_date,'%m-%d') BETWEEN '12-01' AND '02-28' THEN 'Winter'
ELSE 'Regular'
END;
select * from a_sales;
with ss as 
(select sales_season,SUM(Revenue) AS Total_Seasonal_Revenue,product_category
from a_sales
group by sales_season,product_category),
ran as (
select Rank()OVER(partition by sales_season order by Total_Seasonal_Revenue desc) as Ranking,sales_season,product_category,Total_Seasonal_Revenue
from ss
)
select Ranking,sales_season,product_category,Total_Seasonal_Revenue
from ran
where Ranking=1
order by Total_Seasonal_Revenue desc;
-- Verdict : In Summer Season Beauty Products are generating more revenue --


-- Product Rating Analysis --
select product_category,COUNT(rating) as num_of_ratings from a_sales where rating>=3 group by product_category order by num_of_ratings desc;
-- Books are being the best selling products --
alter table a_sales
add column rating_label varchar(20);
UPDATE a_sales
SET rating_label =
CASE
WHEN rating IS NULL THEN 'No Rating'
WHEN rating >= 4.5 THEN 'Excellent'
WHEN rating >= 4.0 THEN 'Good'
WHEN rating >= 3.0 THEN 'Average'
WHEN rating >= 2.0 THEN 'Poor'
ELSE 'Bad'
END;
select rating_label , COUNT(*) as Total_no_products
from a_sales
group by rating_label
order by Total_no_products desc;
-- Verdict: Poor Rated Products are being sold in larger amounts --


-- Products by rating & season --
select distinct product_category,rating_label,sales_season,order_date
from a_sales
where sales_season='Festive' and rating_label='Excellent';
SELECT customer_region, sales_season,
SUM(Revenue) AS revenue
FROM a_sales
GROUP BY customer_region, sales_season
ORDER BY customer_region, revenue DESC;

-- Average Revenue by sales_season --
SELECT 
sales_season,
ROUND(AVG(Revenue),2) AS avg_revenue
FROM a_sales
GROUP BY sales_season;

-- Monthly Trend --
Select month(order_date) as `month`,ROUND((Avg(Revenue)),2) as Average_Revenue
from a_sales
group by  month(order_date) 
order by `month`;

-- Total Units Sold Per Category --
select product_category,SUM(quantity_sold) as Total_Quantity
from a_sales
group by product_category
order by Total_Quantity desc;
-- Beauty products are being sold in higher amounts --

-- Rating vs Revenue --
Select rating_label,ROUND((AVG(Revenue)),2) as Average_Sales
from a_sales
group by rating_label
order by Average_Sales desc;

-- High Revenue but low_rating Products --
SELECT product_category,
SUM(Revenue) AS total_revenue,
ROUND((AVG(rating)),2) AS avg_rating
FROM a_sales
GROUP BY product_category
HAVING avg_rating < 3.5
ORDER BY total_revenue DESC;


-- Excellent Products with Low Budget --
Select product_id,product_category,price
from a_sales
where rating_label='Excellent' and price<200 and discount_percent>=20
order by price asc;
-- Sports and Beauty Products are cheap and best products --


-- Sports Products analysis --
Select product_category,sales_season,SUM(Revenue) as Revenue_gained
from a_sales
where product_category='Sports'
group by product_category,sales_season
order by Revenue_gained desc;

-- Comparing Discount effect on sales --
SELECT product_category,
AVG(discount_percent) AS avg_discount,
SUM(quantity_sold) AS total_units
FROM a_sales
GROUP BY product_category
order by total_units desc;
-- Beauty drives revenue due to high volume & discount dependency--

-- Revenue Contribution by each product category --
SELECT 
product_category,
ROUND(SUM(Revenue) * 100 /
(SUM(SUM(Revenue)) OVER()),2) AS revenue_share
FROM a_sales
GROUP BY product_category
order by revenue_share desc;
-- Beauty Products are giving the highest revenue share --




