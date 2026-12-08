CREATE DATABASE wastewise_db;
USE wastewise_db;
create table batch_data (
Batch_Id varchar(10) primary key,
Store_ID VARCHAR(10),
    Product_ID VARCHAR(20),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Received_Date DATE,
    Expiry_Date DATE,
    Report_Date DATE,
    Quantity_Received INT,
    Quantity_Sold INT,
    Quantity_Damaged INT,
    Quantity_Expired INT,
    Closing_Stock INT,
    Unit_Cost DECIMAL(10,2),
    Selling_Price DECIMAL(10,2),
    Supplier VARCHAR(100),
    Storage_Type VARCHAR(50),
    Primary_Waste_Status VARCHAR(50),
    Waste_Quantity INT,
    Waste_Cost DECIMAL(10,2),
    Potential_Revenue DECIMAL(10,2),
    Waste_Rate_Pct DECIMAL(6,2)
);
USE wastewise_db;

SELECT COUNT(*) AS total_records
FROM batch_data;
select * from batch_data limit 5;
select Product_Name, SUM(Waste_Cost) as Total_Waste_Cost from batch_data
 group by Product_Name
 order by Total_Waste_Cost desc 
 limit 5;
 select Store_ID, round(avg(Waste_Rate_Pct),2) AS Average_waste_rate
 from batch_data
 group by Store_ID 
 order by Average_waste_rate desc;
 select 
 Supplier, sum(Waste_Cost) as Total_Waste_Cost
 from batch_data
 group by Supplier
 order by Total_Waste_Cost desc;
 SELECT
    Category,
    SUM(Waste_Cost) AS Total_Waste_Cost
FROM batch_data
GROUP BY Category
ORDER BY Total_Waste_Cost DESC;
SELECT
Product_Name, sum(Quantity_Expired) As Total_Expired
from batch_data
group by Product_Name
order by Total_Expired desc limit 5;
select Product_Name, 
sum(Quantity_Sold) as Total_Sold,
sum(Closing_Stock) as Total_Closing_Stock
from batch_data
Group by Product_Name
Order by Total_Closing_Stock desc
limit 10;
SELECT
    Product_Name,
    SUM(Quantity_Sold) AS Total_Sold,
    SUM(Closing_Stock) AS Total_Closing_Stock,
    ROUND(
        SUM(Closing_Stock) /
        NULLIF(SUM(Quantity_Sold), 0) * 100,
        2
    ) AS Stock_to_Sales_Pct
FROM batch_data
GROUP BY Product_Name
ORDER BY Stock_to_Sales_Pct DESC
LIMIT 10;
select
Store_ID,
sum(Quantity_Sold) as Total_Sold,
sum(Waste_Quantity) as Total_Waste
from batch_data
Group By Store_ID
order by Total_Waste desc ;
select
month(Report_Date) as waste_month,
monthname(Report_Date) as month_name,
sum(Waste_Quantity) as Total_Waste
from batch_data
group by month(Report_Date),monthname(Report_Date)
order by Waste_Month ;
select 
product_name , sum(Closing_Stock) as Total_Closing_Stock
from batch_data
group by product_name
order by Total_Closing_Stock desc
limit 5;
SELECT
    Category,
    SUM(Waste_Cost) AS Category_Waste_Cost,
    ROUND(
        SUM(Waste_Cost) /
        (SELECT SUM(Waste_Cost) FROM batch_data) * 100,
        2
    ) AS Waste_Contribution_Pct
FROM batch_data
GROUP BY Category
ORDER BY Waste_Contribution_Pct DESC;
select avg(product_waste_cost) as Average_Waste_Cost
from (
select Product_Name,
 sum(Waste_Cost) as Product_Waste_Cost
 from batch_data
 group by Product_Name
 ) as Product_Costs;
 select Product_Name, sum(Waste_Cost) As Total_Waste_Cost
 From batch_data
 group by Product_Name
 having sum(Waste_Cost)>414.9152
 order by Total_Waste_Cost desc;
 create table product_details(
 Product_ID VARCHAR(20) PRIMARY KEY,
    Brand VARCHAR(100),
    Shelf_Life_Days INT
);
insert into product_details values('P001', 'FreshFarm', 7);
insert into product_details values('P002', 'DailyBake', 3);
insert into product_details values('P003', 'DairyBest', 5);
insert into product_details values('P004', 'OceanFresh', 2);
insert into product_details values('P005', 'GreenBasket', 10);
select * from product_details;
select
b.Product_Name,
p.Brand,
p.Shelf_Life_Days
from batch_data b
inner join product_details p
ON b.Product_ID = p.Product_ID;
select
b.Product_ID,
b.Product_Name,
p.Brand
from batch_data b
left join product_details p 
on b.Product_ID=p.Product_ID;
