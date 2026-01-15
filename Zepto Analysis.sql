select * from zepto_v2;
select * from zepto_v2 limit 10;
select count(*)from zepto_v2;
alter table zepto_v2 rename column ï»¿Category to category;
select * from zepto_v2 where  category is null or name is null or mrp is null
or discountPercent is null or availableQuantity is null
or discountedSellingPrice is null or weightInGms is null 
or outOfStock is null or quantity is null;
select outOfStock,count(*) from zepto_v2 group by outOfStock;
select name,count(*) as "Number Of Sku_ids" from zepto_v2 
group by name having count(*) > 1
order by count(*)desc;
select * from zepto_v2 where mrp=0 or discountedSellingPrice=0;
SET SQL_SAFE_UPDATES = 0;
delete from zepto_v2 where mrp= 0;
SET SQL_SAFE_UPDATES = 1;
ALTER TABLE zepto_v2 
MODIFY mrp DECIMAL(10,2),
MODIFY discountedSellingPrice DECIMAL(10,2);
update zepto_v2 set mrp=mrp/100.0,discountedSellingPrice=discountedSellingPrice/100.0;
select mrp,discountedSellingPrice from zepto_v2;
-- 01. Find the top 10 best-value products based on the discount percentage. 
select distinct name,mrp,discountedSellingPrice from zepto_v2
order by discountedSellingPrice limit 10;
-- 02.What are the Products with High MRP but Out of Stock
select distinct name,mrp 
from zepto_v2 
where outOfStock = TRUE and mrp > 300 order by mrp desc;
-- Q3.calculate estimates revenue for each category.
select category,sum(discountedSellingPrice*availableQuantity) as total_revenue from zepto_v2
group by category order by total_revenue;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%. 
select distinct name,mrp,discountPercent from zepto_v2 where mrp>500 and discountPercent<10
order by mrp desc,discountPercent desc;
-- 05. Identify the top 5 categories offering the highest average discount percentage. 
select category,round(AVG(discountPercent),2) as AVG_discount
from zepto_v2 group by category order by AVG_discount desc limit 5;
-- 06. Find the price per gram for products above 100g and sort by best value. 
select distinct name,weightInGms,discountedSellingPrice,round(discountedSellingPrice/weightInGms,2) as price_per_gram
from zepto_v2 where weightInGms>=100 order by price_per_gram;
-- Q7.Group the products into categories like Low, Medium, Bulk. 
select distinct name,weightInGms,
Case when weightInGms<1000 then 'low'
 when weightInGms<5000 then 'medium'
 else 'Bulk' end as Weight_category
from zepto_v2;
-- 08.What is the Total Inventory Weight Per Category
select category,sum(weightInGms*availableQuantity) as Total_weight
from zepto_v2 group by category order by Total_weight;





