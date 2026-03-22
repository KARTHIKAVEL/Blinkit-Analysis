select * from blinkit_data; 

SELECT CAST(SUM(Total_Sales)/100000 AS DECIMAL(10,2)) AS Total_Sales_Lakhs
from blinkit_data
where Item_fat_Content ='Low Fat';

SELECT CAST(AVG(Total_Sales) AS Decimal(10,1)) AS Average_Sales 
FROM blinkit_data; 

select count(*) AS No_of_items from blinkit_data; 

SELECT Item_Fat_Content, 
	CAST(Sum(Total_Sales)/1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands, 
    CAST(AVG(Total_Sales) AS Decimal(10,1)) AS Average_Sales,
	count(*) AS No_of_items,
	CAST(AVG(Rating) AS Decimal(10,2)) AS Average_Rating
From blinkit_data
group by Item_Fat_Content
Order by Total_Sales_Thousands DESC;

SELECT Item_Type, 
	CAST(Sum(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales, 
    CAST(AVG(Total_Sales) AS Decimal(10,1)) AS Average_Sales,
	count(*) AS No_of_items,
	CAST(AVG(Rating) AS Decimal(10,2)) AS Average_Rating
From blinkit_data
group by Item_Type
Order by Total_Sales DESC;  
 
SELECT 
    Outlet_Location_Type,
    CAST(IFNULL(SUM(CASE WHEN Item_Fat_Content IN ('LF', 'low fat', 'Low Fat') 
                         THEN Total_Sales END), 0) AS DECIMAL(10,2)) AS `Low Fat`,
    CAST(IFNULL(SUM(CASE WHEN Item_Fat_Content IN ('reg', 'Regular') 
                         THEN Total_Sales END), 0) AS DECIMAL(10,2)) AS `Regular`
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type; 

Select Outlet_Establishment_Year,
	CAST(Sum(Total_Sales) AS Decimal(10,2)) AS Total_Sales,
    CAST(AVG(Total_Sales) AS Decimal(10,1)) AS Average_Sales,
    count(*) AS No_of_items,
    CAST(AVG(Rating) AS Decimal(10,2)) AS Average_Rating
FROM blinkit_data 
GROUP BY Outlet_Establishment_Year 
ORDER BY Total_Sales DESC; 


SELECT Outlet_Size,
	CAST(SUM(Total_Sales) AS Decimal(10,2)) AS Total_Sales, 
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data 
GROUP BY Outlet_Size 
ORDER BY Total_Sales DESC; 

Select Outlet_Location_Type,
	CAST(Sum(Total_Sales) AS Decimal(10,2)) AS Total_Sales,
	CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
    CAST(AVG(Total_Sales) AS Decimal(10,1)) AS Average_Sales,
    count(*) AS No_of_items,
    CAST(AVG(Rating) AS Decimal(10,2)) AS Average_Rating
FROM blinkit_data 
where Outlet_Establishment_Year = 2020 
GROUP BY Outlet_Location_Type 
ORDER BY Total_Sales DESC; 


Select Outlet_Type,
	CAST(Sum(Total_Sales) AS Decimal(10,2)) AS Total_Sales,
	CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
    CAST(AVG(Total_Sales) AS Decimal(10,1)) AS Average_Sales,
    count(*) AS No_of_items,
    CAST(AVG(Rating) AS Decimal(10,2)) AS Average_Rating
FROM blinkit_data 
GROUP BY Outlet_Type 
ORDER BY Total_Sales DESC; 


