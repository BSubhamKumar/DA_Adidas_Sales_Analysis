select * from adidas_Sales;

-- 1) total revenue based on each region
select region, sum(total_sales) as revenue
from adidas_sales
group by region
order by revenue desc;

-- 2) total profit based on region
select region, ROUND(sum(operating_profit)::numeric, 2) as total_profit
from adidas_Sales
group by region
order by 2 desc;

-- 3)total units sold from every region with total sales and profit with average margin
-- select region, sum(units_sold), sum(total_sales), ROUND(sum(operating_profit)::numeric, 2) as total_profit,
-- round(avg(operating_margin)::numeric ,2) as average_margin
-- from adidas_sales
-- group by region;
SELECT 
region,
SUM(units_sold) AS total_units_sold,
SUM(total_sales) AS total_sales,
ROUND(SUM(operating_profit)::NUMERIC, 2) AS total_profit,
CONCAT(ROUND((AVG(operating_margin) * 100) :: numeric, 2),'%') AS average_margin
FROM adidas_sales
GROUP BY region
ORDER BY total_profit DESC;

-- 4) total units sold with total revenue in different sales method
select sales_method, sum(units_sold) as total_units_sold , ROUND(sum(total_sales)::numeric, 2) as total_revenue, 
ROUND(sum(operating_profit)::numeric, 2) as total_profit
from adidas_sales
group by sales_method;

-- 5) top 5 sales in which products, with total profit
select product, ROUND(sum(total_sales)::numeric, 2) as total_revenue, 
ROUND(sum(operating_profit)::numeric, 2) as total_profit
from adidas_sales
group by product
order by total_revenue
limit 5;

-- 6) average price of the products
select product, round(avg(price_per_unit)::numeric ,2) as average_price
from adidas_Sales
group by product
order by 2;

select * from adidas_Sales;