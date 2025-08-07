
Use Mobile_Sales
Go

Select *
  From Mobile_Sales ;


	Select Round(sum(price_per_unit * units_sold),2) as Total_Sales
	  From Mobile_Sales;


  Select Sum(Units_Sold) as Total_Quantity
     from Mobile_Sales;

Alter Table Mobile_Sales
  Add Sales float ;

  Update Mobile_Sales
  Set Sales = Price_Per_Unit* Units_Sold ;

 --City Wise Sales 

 Select City, Sum(Sales) as total_sales
    From Mobile_Sales
	Group by City 
	   order by total_Sales Desc ;


 ----Top 5 cities with highest sales 

	 Select  Top 5 City, Round(Sum(Sales),2) as total_sales
    From Mobile_Sales
	Group by City 
	   order by total_Sales Desc;


-----Month Wise Quantity Sold and sales 

Select Month , sum(Units_Sold) as Total_quantity
   From Mobile_Sales
   Group by Month 
     Order by Total_quantity Desc;


------Inserting a column with Month name instead of Month Number 

Alter Table Mobile_sales
   Add Month_name Varchar(20) ;

   Update Mobile_Sales
     Set Month_name = 
	  Case Month
	    When 1 then 'January'
		When 2 then 'February'
		when 3 then 'March'
		When 4 then 'April'
		When 5 then 'May'
		When 6 then 'June'
		When 7 then 'July'
		When 8 then 'August'
		When 9 then 'September'   
		When 10 then 'October'
		When 11 then 'November'
		When 12 then 'December' End 


----Month Name wise Quantity and sales

Select Month_name, month, sum(Units_Sold) as Total_quantity , Round(sum(sales),2) as Total_Sales
   From Mobile_Sales
   Group by Month_name  , month
     Order by Total_quantity , Total_Sales Desc;




------  Group of Age based on customer_age data 

Alter Table Mobile_Sales
 Add Age_Category varchar(20) ;


 Alter Table Mobile_Sales
    Drop Column Age_Group ;


 Update Mobile_Sales
  Set Age_Category = 
      Case 
	    When Customer_Age between 18 and 25 then '18-25'
		when customer_Age between 26 and 35 then '26-35'
		when Customer_Age between 36 and 45 then '36-45'
		when Customer_Age between 46 and 60 then '46-60'
		when Customer_Age > 60 then '60+'
		End 



----- Age and Mobile model wise sales 

  Select Customer_age , Mobile_Model , Sum(sales) as Total_sales
     From Mobile_Sales
	   Group by Mobile_Model , Customer_Age
	   Order by Total_Sales Desc ;

---- Age category wise sales 

Select Age_category, Round(Sum(Sales), 2) as Total_Sales
   From Mobile_Sales
      Group by Age_category ;



----- Top Brands by Units Sold 

Select Brand  , Sum(units_Sold) as Total_Quantity_sold
    From Mobile_Sales 
	Group by Brand 
	  Order by Total_Quantity_sold Desc 
	  Offset 0 Rows Fetch next 5 rows only ;



-----------Average Sales by Payment Method


Select Payment_Method, Round(AVG(sales),2) as Average_Sales
   From Mobile_Sales
     Group by Payment_Method
	 Order by Average_Sales Desc ;



-----Sales Trend Over Days(Day wise Sales)

 Select Year, Month , Day , Round(Sum(sales),2) as Daily_Sales
    From Mobile_Sales 
	Group by Year, Month , Day 
	 Order by Daily_Sales Desc ;

 Select Year, Day , Round(Sum(sales),2) as Daily_Sales
    From Mobile_Sales 
	Group by Year, Day 
	 Order by Daily_Sales Desc ;



----Customer Age Category and Average Purchase------

 Select Age_Category , Avg(Sales) as Average_Sales
  From Mobile_Sales
    group by Age_Category
	   order by Average_Sales;


-------Most popular Mobile Brands---------------------


Select Brand , Sum(units_sold) as Total_quantity_Sold
   From Mobile_Sales
     Group by Brand
	    order by Total_quantity_Sold ;


------------------Overall Sales Summary -------

 Select Count(*) as Total_transactions,
         Round( sum(sales),2) as total_Sales ,
		 Round( avg(sales),2)  as average_Sales_per_transactions 
			    From Mobile_Sales ;


-----Top 3 brands by sales in each city ----------

	SELECT *
		FROM (
		  SELECT 
			City,
			Brand,
			SUM(Sales) AS Total_Sales,
			RANK() OVER (PARTITION BY City ORDER BY SUM(Sales) DESC) AS Brand_Rank
		  FROM Mobile_Sales
		  GROUP BY City, Brand
		) Ranked
		WHERE Brand_Rank <= 3
		ORDER BY City, Brand_Rank;


------------Average Sales per invoice vs total sales--------

  Select transaction_id , 
              sum(Sales) as total_Sales ,
			     Avg(Sales) as avg_sales_per_transaction
				   from Mobile_Sales 
				    group by Transaction_ID ;


----------which age group spents the most on transactions ----

 select age_category ,  count(*) as no_of_transactions,
				sum(Sales) as Total_Sales,
					Avg(SaleS) as avg_Sales 
					From Mobile_Sales 
						Group by age_category ;


------Contribution percentage of each brand to sales -----------


  Select brand, round( sum(sales) , 2) as brand_Sales ,
			round( sum(Sales)*100 / (select sum(Sales) from Mobile_Sales ) , 2)  as sales_percentage 
                  From Mobile_Sales
				    Group by brand ;


--------------Month-over-Month (MoM) Sales Growth----------------------


   SELECT 
  Month,
  SUM(Sales) AS Monthly_Sales,
  LAG(SUM(Sales)) OVER (ORDER BY Month) AS Prev_Month_Sales,
  ROUND(
    (SUM(Sales) - LAG(SUM(Sales)) OVER (ORDER BY Month)) * 100.0 / NULLIF(LAG(SUM(Sales)) OVER (ORDER BY Month), 0),
    2
  ) AS MoM_Growth_Percentage
FROM Mobile_Sales
GROUP BY Month
ORDER BY Month;


-------------------------Most Popular Payment Method by Brand -----------

Select Brand , Payment_Method , total_sales
  from ( select 
			brand , payment_method , sum(Sales) as total_sales , 
			  rank() over( partition by brand order by sum(Sales) Desc ) as Rank 
			    From Mobile_Sales
				Group by Brand , Payment_Method ) 
				  ranked where rank= 1 ;



	----------------------------------xxxxxx------------------------------------------------------------			  







				  

		   













	