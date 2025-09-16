use sales_analysis;
CREATE TABLE sales_data (
    Product_ID INT,
    Sale_Date DATE,
    Sales_Rep VARCHAR(50),
    Region VARCHAR(50),
    Sales_Amount DECIMAL(10,2),
    Quantity_Sold INT,
    Product_Category VARCHAR(50),
    Unit_Cost DECIMAL(10,2),
    Unit_Price DECIMAL(10,2),
    Customer_Type VARCHAR(20),
    Discount DECIMAL(4,2),
    Payment_Method VARCHAR(50),
    Sales_Channel VARCHAR(50),
    Region_and_Sales_Rep VARCHAR(100)
);
select * from sales_data;
## Monthly Revenue & Order Volume
SELECT monthname(Sale_Date) as Month,
sum(Sales_Amount) as Monthly_Sales,
count(*) as Total_orders,
sum(Quantity_Sold) as Total_Quantity 
from sales_data 
group by Month 
order by Monthly_Sales DESC;
--output-
--Month	  | Monthly_Sales |	 Total_orders  |  Total_Quantity
--january	495420.37	       103	               2549
--November	467482.9	        95	               2129
--October	460378.78	        88	               2386
--August	443171.28	        93	               2336
--April	    438992.61	        81	               1977
--June	    418458.34	        92	               2276
--March	    402638.77	        80	               2069
--December	392643.58	        85	               2183
--May	    389078.76	        72	               1968
--July	    374242.88	        68	               1603
--February	368919.36	        75	               2064
--September	367837.6	        68	               1815


## Yearly Revenue & Order Volume
SELECT EXTRACT(YEAR from Sale_Date) as Year,
sum(Sales_Amount) as Yearly_Sales,
count(*) as Total_orders,
sum(Quantity_Sold) as Total_Quantity 
from sales_data 
group by Year 
order by Yearly_Sales DESC;
--output
--Year	Yearly_Sales	Total_orders	Total_Quantity
--2023	4999937.22	        997	           25278
--2024	19328.01	         3	            77


## Top 5 Revenue-Generating Months
SELECT monthname(Sale_Date) as Month,
sum(Sales_Amount) as Monthly_Sales 
from sales_data 
group by Month 
order by Monthly_Sales DESC 
limit 5;
--output--
--Month	    Monthly_Sales
--January	 495420.37
--November	 467482.9
--October	 460378.78
--August	 443171.28
--April	     438992.61


## Monthly Average Revenue per Order
SELECT 
    monthname(Sale_Date) AS Month,
    SUM(Sales_Amount) / COUNT(*) AS Avg_Revenue_Per_Order
FROM sales_data
GROUP BY Month
ORDER BY Month;
-output
--Month	  Avg_Revenue_Per_Order
--April	      5419.661852
--August	  4765.282581
--December	  4619.336235
--February	  4918.9248
--January	  4809.906505
--July	      5503.571765
--June	      4548.460217
--March	      5032.984625
--May	      5403.871667
--November	  4920.872632
--October	  5231.577045
--September	  5409.376471

## Revenue by Region 
select Region, sum(Sales_Amount) as Revenue 
from sales_data
group by Region;

--output
--Region	 Revenue
--North	     1369612.51
--West	     1235608.93
--South	     1154250.86
--East	     1259792.93



## Payment Method by Revenue
select Payment_Method, sum(Sales_Amount) as Revenue 
from sales_data
group by Payment_Method; 
--output--
--Payment_Method | Revenue
--Cash	         |1544338.54
--Bank Transfer	 |1717363.17
--Credit Card	 |1757563.52


select Product_Category, sum(Sales_Amount) as Revenue 
from sales_data
group by Product_Category 
having Revenue > 150000;
--output---
Product_Category | Revenue
Furniture        |1260517.69
Food             |1201773.54
Clothing         |1313474.36
Electronics      |1243499.64







