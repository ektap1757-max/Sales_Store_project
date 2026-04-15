use sales_store

select * from salesstore
 
--creating a copy of the original data

select * into sales
from salesstore

--We will work on creating a copy of the existing data and modifying it within a new table named sales, 
--while ensuring that the original table remains unchanged and intact.

select * from sales

--Now we will clean the data and transform it into a proper, structured format.
--Will transform gender column values F to Female & M to Male.

update sales set gender ='Female' where gender='F'
update sales set gender ='Male' where gender='M'

--will change payment_mode CC to Credit Card

update sales set payment_mode ='Credit card'
where payment_mode='cc'

--Now we will change column name quantiy to quantity and prce to price.

execute sp_rename 'sales.quantiy','quantity','column'
execute sp_rename 'sales.prce','price','column'

--We will conduct a check to identify any duplicate data

select transaction_id, count(transaction_id) as total_Count
from sales
group by transaction_id
having count(transaction_id)>1

--We will review the data to confirm whether duplicate values are the same.

with cte as
(select *,
row_number()over(partition by transaction_id order by transaction_id) as row_num
from sales)

select * from cte 
where transaction_id in ('TXN240646','TXN342128','TXN855235','TXN981773')

--We will remove duplicate values from our dataset.

with cte as
(select *,
row_number()over(partition by transaction_id order by transaction_id) as row_num
from sales)

delete from cte 
where row_num>1
  
--We will verify whether any column in the dataset contains NULL values.

select * from sales
where transaction_id is null 
or customer_id is null
or customer_name is null
or customer_age is null
or gender is null
or product_id is null
or product_name is null
or product_category is null
or Quantity is null
or price is null
or payment_mode is null
or purchase_date is null
or time_of_purchase is null
or status is null

--We will update and remove any NULL values that are not defined in our dataset.
--We will delete all rows in which the transaction_id field is NULL.

1. delete from sales
   where transaction_id is null

--We will update those null values by referencing matching data from other rows within the dataset.”

2. select * from sales
   where customer_id ='CUST1003'

   update sales set customer_name='Mahika Saini',
   customer_age=35, gender ='Male'
   where transaction_id ='TXN432798'

3.  select * from sales
    where customer_name='Ehsaan Ram'

    update sales set customer_id ='CUST9494'
    where transaction_id ='TXN977900'

4.  select * from sales
    where customer_name='Damini Raju'

    update  sales set customer_id='CUST1401'
    where transaction_id='TXN985663'


 --The next step involves analyzing the dataset to uncover trends and create valuable business insights.

 --1. What are the top 5 most selling products by qauntity?

 select * from sales
  
  select top 5 product_name,sum(quantity) as total_sold
  from sales 
  where status ='delivered'
  group by product_name
  order by total_sold desc

--Bussiness Problem: we don't know which products are most in demand.
--Bussiness impact: Helps priortize stock and boost sales throgh targeted promotions.

---------------------------------------------------------------------------------------------------
  
-- 2. which products are most frequently cancelled?

 select * from sales

  select top 5 product_name,count(quantity) as total_qty_cancelled
  from sales 
  where status ='cancelled'
  group by product_name
  order by total_qty_cancelled desc

--Bussiness problem: Frequent cancellations affect revenue and customer trust.
--Bussiness impact: Identify poor-performing products to improve qaulity or remove from catalog.

------------------------------------------------------------------------------------------------------

--3. What time of the day has the highest number of purchases?

select * from sales

select 
case  
when datepart(hour,time_of_purchase) between 0 and 4 then 'Night'
when datepart(hour,time_of_purchase) between 5 and 11 then 'Morning'
when datepart(hour,time_of_purchase) between 12 and 17 then 'Afternoon'
when datepart(hour,time_of_purchase) between 18 and 23 then 'Evening'
end,
count(transaction_id) as total_orders
from sales
group by case  
when datepart(hour,time_of_purchase) between 0 and 4 then 'Night'
when datepart(hour,time_of_purchase) between 5 and 11 then 'Morning'
when datepart(hour,time_of_purchase) between 12 and 17 then 'Afternoon'
when datepart(hour,time_of_purchase) between 18 and 23 then 'Evening'
end
order by total_orders desc

--Bussiness Problem: Analyze transaction data to uncover the peak sales time.
--Business Impact: Improved staffing efficiency, targeted promotional activities,
--and balanced server load distribution.

---------------------------------------------------------------------------------------------------

--4. Who are top 5 highest spending customers?

select * from sales

select top 5 customer_id,customer_name, sum(price * quantity) as total_amount
from sales
where status != 'cancelled'
group by customer_id,customer_name
order by total_amount desc

--Bussiness problem: Identify VIP Customer
--Bussiness Impact: Personalized offers, loyalty rewards, and retention.

---------------------------------------------------------------------------------------------------

--5. Which product categories generate the highest revenue?

select * from sales

select top 1 product_category, sum(price* quantity) as revenue 
from sales
where status != 'return' or status !='cancelled'
group by product_category
order by revenue desc

--Bussiness problem: Identify the top-performing product category
--Bussiness impact: Refine product strategy, supply chain, and promotion.
--allowing the bussiness to invest more in high-margin or high-demand categories.

---------------------------------------------------------------------------------------------------

--6. What is the return/cancellation rate per category?

select * from sales

--Return Percentage
select product_category,
format(count(case when status= 'returned' then 1 end)* 100.0/ count(*),'N2')+ ' %' as returned_per
from sales
group by product_category
order by returned_per desc

--Cancellation Percentage
select product_category,
format(count(case when status='cancelled' then 1 end)* 100.0/ count(*),'N2')+' %' as cancelled_per
from sales
group by product_category
order by cancelled_per desc

--Bussiness problem: Monitor dissatisfaction trends per category 
--Bussiness Impact: Reduce returns, improve product descriptions/expectations.
--Helps identify and fix product or logistics issues.

---------------------------------------------------------------------------------------------------

--7. What is the most preferred payment mode?

select * from sales

select Payment_mode,count(*) as Tota_count
from sales
group by Payment_mode
order by Tota_count desc

--Bussiness problem: Know which payment options cunstomers prefer.
--Bussiness impact: streamline payment processing, prioritize popular modes.


--8. How does age group affect purchasing behavior?

select * from sales
select case
when customer_age between 18 and 25 then '18-25 (Teenager)' 
when customer_age between 26 and 39 then '26-39 (Adult)' 
when customer_age between 40 and 60 then '40-60 (Oldage)'
end as Customer_age, sum(quantity * price) as total_amnt
from sales
group by case
when customer_age between 18 and 25 then '18-25 (Teenager)' 
when customer_age between 26 and 39 then '26-39 (Adult)' 
when customer_age between 40 and 60 then '40-60 (Oldage)'
end
order by total_amnt desc

--Bussiness problem: Understand customer demographics.
--Bissiness impact: Targeted marketing and product recommendations by age group.

---------------------------------------------------------------------------------------------------

--9. What's the monthly sales trend?

select * from sales

select
format(purchase_date,'yyyy-MM') as year_month_wise,
sum(price*quantity) as Total_sales
from sales
group by format(purchase_date,'yyyy-MM') 

--Bussiness problem: sales fluctuations go unnoticed.
--Bussiness impact: Plan inventory and marketing according to seasonal trends.

---------------------------------------------------------------------------------------------------
 --10. Are certain genders buying more specific product category?

 select * from sales

 select *
 from
 (select gender,product_category
 from sales
 ) as table_one
pivot 
(
 count(gender) 
 for gender in
 (male,female)
 ) as Table_second
 order by product_category

 --Bussiness problem: Gender-based product preferences.
 --Bissiness impact: personalized ads, gender-focused campaigns.

---------------------------------------------------------------------------------------------------













































