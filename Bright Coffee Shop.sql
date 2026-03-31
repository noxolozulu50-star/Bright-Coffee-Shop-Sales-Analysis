select *
 from `workspace`.`default`.`bright_coffee_shop_analysis` limit 100;

---Checking for null values
Select*
from`workspace`.`default`.`bright_coffee_shop_analysis`
Where transaction_id is NULL OR 
transaction_date is NULL
OR transaction_time is NULL OR store_id Is NULL OR transaction_qty is NULL OR store_location is NULL 
OR product_id IS NULL OR product_category IS NULL OR product_type IS NULL OR product_detail IS NULL OR unit_price IS NULL;
 --- No rows returned

---count unique product id
select distinct count (product_id) as `unique_product-_id`
From `workspace`.`default`.`bright_coffee_shop_analysis`;

---Number of customers do we have
select distinct count(transaction_id) As no_of_rows
from `workspace`.`default`.`bright_coffee_shop_analysis`;

---transaction count per store
select store_location,
count(transaction_id) As no_of_transaction
from `workspace`.`default`.`bright_coffee_shop_analysis`
group by store_location;

---time min
select min(transaction_time) As time_min
from `workspace`.`default`.`bright_coffee_shop_analysis`;

---time max
select max(transaction_time) As time_max
from `workspace`.`default`.`bright_coffee_shop_analysis`;

--- time case statement
select sum(transaction_qty*unit_price), count(transaction_id),case
when transaction_time between "06:00:00" and "11:59:59" then "morning"
when transaction_time between "12:00:00" and "16:59:59" then "afternoon"
when transaction_time between "17:00:00" and "19:59:59" then "evening" else "night"
end as time_basket
from `workspace`.`default`.`bright_coffee_shop_analysis`
group by all;

--- day mon-sun
select dayname (to_date(transaction_date)) As day_of_the_week
from `workspace`.`default`.`bright_coffee_shop_analysis`;

---month jan to june
select  store_location, sum(transaction_qty*unit_price) As Total_revenue, monthname(to_date(transaction_date)) As month_names
from `workspace`.`default`.`bright_coffee_shop_analysis`
group by all 
order by Total_revenue desc;

---month id
select to_char(to_date(transaction_date),"yyyymm") As month_id
from `workspace`.`default`.`bright_coffee_shop_analysis`;

--- total revenue
select sum(transaction_qty*unit_price) As Total_revenue
from `workspace`.`default`.`bright_coffee_shop_analysis`;

--- cheapest product
select product_category,product_detail,product_type, min(unit_price) As cheapest_product
from `workspace`.`default`.`bright_coffee_shop_analysis`
group by all 
order by cheapest_product asc;

--- expensive product
select product_category,product_detail,product_type, max(unit_price) As expensive_product
from `workspace`.`default`.`bright_coffee_shop_analysis`
group by all 
order by expensive_product desc;

---comprehensive analysis
Select count(transaction_id) As no_transaction,
      count(product_id) As product_sold,
      sum(transaction_qty*unit_price) As Total_revenue,
      sum(transaction_qty) As quantity_sold,
      store_location,
      product_id,
      product_category,
      product_type,
      unit_price,
      to_char(to_date(transaction_date),"yyyymm") As month_id,
      monthname(to_date(transaction_date)) As month_names,
      dayname(to_date(transaction_date)) As day_of_the_week,
      case
      when transaction_time between "06:00:00" and "11:59:59" then "morning"
      when transaction_time between "12:00:00" and "16:59:59" then "afternoon"
      when transaction_time between "17:00:00" and "19:59:59" then "evening" else "night"
      end As time_basket,
      CASE WHEN unit_price <= 10 THEN "Budget"
      when unit_price <= 20 THEN "Standard"
       when unit_price <= 30 THEN "Premium" else "Deluxe"
       End As Price_basket
       from `workspace`.`default`.`bright_coffee_shop_analysis`
       group by ALL 
       order by Total_revenue desc;