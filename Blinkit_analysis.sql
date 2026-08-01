create database blinkit;
use blinkit;
select*from blinkit; 
select count(*) from blinkit; 

-- Data cleaning
SET SQL_SAFE_UPDATES = 0;
update blinkit
set Item_Fat_Content=
case
when Item_Fat_Content in ('LF','low fat') then 'Low Fat'
when Item_Fat_Content = 'reg' then 'Regular'
else Item_Fat_Content
end;
SET SQL_SAFE_UPDATES = 1;
select*from blinkit; 
select distinct(Item_Fat_Content) from blinkit;


-- Total sales
select cast(sum(Total_Sales)/1000000 as decimal(10,2)) as total_sales_millions from blinkit;
-- Average sales
select cast(avg(Total_Sales) as decimal(10,0)) as avg_sales from blinkit;
-- Number of items
select count(*) as no_of_items from blinkit;
-- Total sales for low fat
select cast(sum(Total_Sales)/1000000 as decimal(10,2)) as total_sales_millions 
from blinkit
where Item_Fat_Content='Low Fat';
-- Total sales in 2022
select cast(sum(Total_Sales)/1000000 as decimal(10,2)) as total_sales_millions 
from blinkit
where Outlet_Establishment_Year=2022;
-- Average ratings
select cast(avg(Rating) as decimal(10,2)) as avg_rating from blinkit;


-- Total sales by fat content
select Item_Fat_Content, cast(sum(Total_Sales) as decimal (10,2)) as tot_sales_fc
from blinkit
group by Item_Fat_Content
order by tot_sales_fc desc;
-- Total sales by fat content in 2022
select Item_Fat_Content, cast(sum(Total_Sales) as decimal (10,2)) as tot_sales_fc
from blinkit
where Outlet_Establishment_Year=2022
group by Item_Fat_Content
order by tot_sales_fc desc;
-- Total sales by item type
select Item_Type, 
cast(sum(Total_Sales) as decimal (10,2)) as tot_sales_it,
cast(avg(Total_Sales) as decimal(10,1)) as avg_sales ,
count(*) as no_of_items,
cast(avg(Rating) as decimal(10,2)) as avg_rating
from blinkit
group by Item_Type
order by tot_sales_it desc
limit 5;
-- Fat content by outlet for total sales
select Outlet_Location_Type, Item_Fat_Content,
cast(sum(Total_Sales) as decimal (10,2)) as tot_sales
from blinkit
group by Outlet_Location_Type, Item_Fat_Content
order by tot_sales;

SELECT 
    Outlet_Location_Type,
    CAST(SUM(CASE 
        WHEN Item_Fat_Content = 'Low Fat' 
        THEN Total_Sales ELSE 0 
    END) AS DECIMAL(10,2)) AS low_fat,

    CAST(SUM(CASE 
        WHEN Item_Fat_Content = 'Regular' 
        THEN Total_Sales ELSE 0 
    END) AS DECIMAL(10,2)) AS regular

FROM blinkit
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;
-- Total sales by outlet establishment
select Outlet_Establishment_Year, cast(sum(Total_sales) as decimal(10,2)) as total_sales_oey
from blinkit
group by Outlet_Establishment_Year
order by Outlet_Establishment_Year asc;


-- Percentage of sales by outlet size
select Outlet_Size, 
cast(sum(Total_sales) as decimal(10,2)) as total_sales,
cast((sum(Total_sales)*100/sum(sum(Total_sales)) over()) as decimal(10,2)) as sales_percentage
from blinkit
group by Outlet_Size
order by total_sales desc;
-- Sales by outlet location
select Outlet_Location_Type, cast(sum(Total_sales) as decimal(10,2)) as total_sales_olt
from blinkit
group by Outlet_Location_Type
order by total_sales_olt desc;
-- All metrics by outlet type
select Outlet_Type, cast(sum(Total_sales) as decimal(10,2)) as total_sales_olt
from blinkit
group by Outlet_Type
order by total_sales_olt desc;
