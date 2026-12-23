1.Order Profit View (vw_Order_Profit)

/***
Dimensions: Order_Id, Full_Date, City_Name, Restaurant_Name
Calculated Fields:
Commission_Earned = Gross_Food_Amount * (Commission_Pct / 100)
Rider_Cost = Distance_KM * Per_Km_Allowance_Inr
Net_Profit = (Commission_Earned + Delivery_Fee + Packaging_Charge) - (Rider_Cost + Discount_Amount)
***/

Select Order_Id,Full_Date,City_Name,Restaurant_Name,Sum(Gross_Food_Amount)Gross_Food_Amount,Sum(Commission_Pct) Commission_Pct,
Sum(Gross_Food_Amount * (Commission_Pct / 100))Commission_Earned,Sum(Distance_KM) Distance_KM,Sum(Per_Km_Allowance_Inr) Per_Km_Allowance_Inr,Sum(Distance_KM * Per_Km_Allowance_Inr) Rider_Cost,
Sum((Gross_Food_Amount * (Commission_Pct / 100)) + Delivery_Fee + Packaging_Charge) - Sum((Distance_KM * Per_Km_Allowance_Inr) + Discount_Amount) Net_Profit
From Fact_Orders A Join Dim_Date B on A.Date_ID=B.Date_ID Join Dim_Restaurant C on A.Restaurant_ID=C.Restaurant_ID
Join Dim_Delivery_Partner D on A.Delivery_Partner_ID=D.Delivery_Partner_ID Join Dim_Vehicle_Type E on D.Vehicle_Type_ID=E.Vehicle_Type_ID
Join Dim_Zone F on D.Zone_Id=F.Zone_Id Join Dim_City G on F.City_ID=G.City_ID
Group by Order_Id,Full_Date,City_Name,Restaurant_Name;


Create View vw_Order_Profit with schemabinding as (
Select Order_Id,Full_Date,City_Name,Restaurant_Name,
Sum(Gross_Food_Amount * (Commission_Pct / 100))Commission_Earned,Sum(Distance_KM * Per_Km_Allowance_Inr) Rider_Cost,
Sum((Gross_Food_Amount * (Commission_Pct / 100)) + Delivery_Fee + Packaging_Charge) - Sum((Distance_KM * Per_Km_Allowance_Inr) + Discount_Amount) Net_Profit
From dbo.Fact_Orders A Join dbo.Dim_Date B on A.Date_ID=B.Date_ID Join dbo.Dim_Restaurant C on A.Restaurant_ID=C.Restaurant_ID
Join dbo.Dim_Delivery_Partner D on A.Delivery_Partner_ID=D.Delivery_Partner_ID Join dbo.Dim_Vehicle_Type E on D.Vehicle_Type_ID=E.Vehicle_Type_ID
Join dbo.Dim_Zone F on D.Zone_Id=F.Zone_Id Join dbo.Dim_City G on F.City_ID=G.City_ID
Group by Order_Id,Full_Date,City_Name,Restaurant_Name);



2.Delivery Speed & Delay View (vw_Delivery_Delay)
  /**
  Dimensions: Order_Id, Restaurant_Name, Cuisine_Name, Partner_Name
  Calculated Fields:
  Kitchen_Delay_Mins = Prep_Time_Mins - Avg_Prep_Time_Mins
  Rider_Travel_Mins = Total_Delivery_Mins - Prep_Time_Mins
  **/

  Create view vw_Delivery_Delay with schemabinding as (
  Select Restaurant_Name,Cuisine_Name,Sum(Prep_Time_Mins-Avg_Prep_Time_Mins) as Kitchen_Delay_Mins,Sum(Total_Delivery_Mins-Prep_Time_Mins) as Rider_Travel_Mins,Sum(NR) as Number_Of_Records from (
  Select  Restaurant_Name,Cuisine_Name,Sum(Prep_Time_Mins) Prep_Time_Mins,Avg(Prep_Time_Mins) Avg_Prep_Time_Mins,
  Sum(Total_Delivery_Mins) Total_Delivery_Mins,Count_big (*) NR from dbo.Fact_Orders A join dbo.Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
  Join dbo.Dim_Cuisine C on B.Cuisine_ID=C.Cuisine_ID Join dbo.Dim_Delivery_Partner D on A.Delivery_Partner_ID=D.Delivery_Partner_ID
  Group by Restaurant_Name,Cuisine_Name) as A
  Group by Restaurant_Name,Cuisine_Name
  )


  Select  Restaurant_Name,Cuisine_Name,Sum(Prep_Time_Mins) Prep_Time_Mins,Avg(Prep_Time_Mins) Avg_Prep_Time_Mins,
  Sum(Total_Delivery_Mins) Total_Delivery_Mins from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
  Join Dim_Cuisine C on B.Cuisine_ID=C.Cuisine_ID Join Dim_Delivery_Partner D on A.Delivery_Partner_ID=D.Delivery_Partner_ID
  Group by Restaurant_Name,Cuisine_Name

3.Customer Value View (vw_Customer_Value)
/**
Dimensions: Customer_id, Customer_Name, Tier_Name
Calculated Fields:
• Total_Orders = COUNT(Order_Id)
• Avg_Order_Value (AOV) = SUM(Gross_Food_Amount) / COUNT(Order_Id)
• Net_Member_Savings = SUM(Discount_Amount) - Subscription_Fee
**/

CREATE OR ALTER VIEW dbo.vw_Customer_Value
WITH SCHEMABINDING
AS
SELECT
    A.Customer_id,
    B.Customer_Name,
    C.Tier_Name,
    COUNT_BIG(*) AS Number_Of_Orders,
    SUM(ISNULL(A.Gross_Food_Amount, 0)) AS Total_Gross_Food_Amount,
    SUM(ISNULL(A.Discount_Amount, 0)) AS Total_Discount_Amount,
    SUM(ISNULL(C.Subscription_Fee, 0)) AS Total_Subscription_Fee
FROM dbo.Fact_Orders AS A
INNER JOIN dbo.Dim_Customer AS B
    ON A.Customer_id = B.Customer_id
INNER JOIN dbo.Dim_Membership AS C
    ON B.Membership_ID = C.Membership_ID
GROUP BY
    A.Customer_id,
    B.Customer_Name,
    C.Tier_Name;
GO

CREATE UNIQUE CLUSTERED INDEX UCI_CI_CN_TN
    ON dbo.vw_Customer_Value (Customer_id, Customer_Name, Tier_Name);
GO