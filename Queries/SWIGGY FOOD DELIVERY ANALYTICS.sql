================================================================================
SQL PORTFOLIO PROJECT: SWIGGY FOOD DELIVERY ANALYTICS (120 QUESTIONS: BASIC TO ADVANCED)
Dataset: 14 Tables (fact_orders, fact_order_items + 12 Dimension Tables)
Target Profile: Data Analyst / BI & SQL Developer (4+ Years Experience)
================================================================================

SCHEMA OVERVIEW
---------------
Fact Tables:
1. fact_orders (order_id, date_id, order_timestamp, customer_id, restaurant_id, delivery_partner_id, payment_method_id, order_status, distance_km, prep_time_mins, total_delivery_mins, gross_food_amount, delivery_fee, packaging_charge, discount_amount, gst_amount, rider_tip, net_order_amount, customer_rating)
2. fact_order_items (order_item_id, order_id, menu_item_id, quantity, unit_price, item_total_amount, customization_note)

Dimension Tables:
3. dim_category (category_id, category_name, meal_slot_preference)
4. dim_city (city_id, city_name, state, region)
5. dim_cuisine (cuisine_id, cuisine_name, is_veg_friendly, avg_prep_time_mins)
6. dim_customer (customer_id, customer_name, email, phone, zone_id, membership_id, signup_date)
7. dim_date (date_id, full_date, day_of_week, is_weekend, month, quarter, year, is_festival_or_event)
8. dim_delivery_partner (delivery_partner_id, partner_name, zone_id, vehicle_type_id, partner_rating, joining_date, is_active)
9. dim_membership (membership_id, tier_name, subscription_fee, extra_discount_pct, free_delivery_limit)
10. dim_menu_item (menu_item_id, item_name, restaurant_id, category_id, is_veg, base_price)
11. dim_payment_method (payment_method_id, method_name, payment_category, provider_type, gateway_fee_pct)
12. dim_restaurant (restaurant_id, restaurant_name, zone_id, cuisine_id, rating, cost_for_two, is_pure_veg, commission_pct)
13. dim_vehicle_type (vehicle_type_id, model_name, fuel_category, max_speed_kmph, per_km_allowance_inr)
14. dim_zone (zone_id, zone_name, city_id, pincode, is_high_demand_zone)


================================================================================
TIER 1: BASIC LEVEL (QUESTIONS 1 - 30)
Focus: SELECT, WHERE, ORDER BY, DISTINCT, GROUP BY, HAVING, Aggregations, Basic INNER JOINs, and NULL Handling
================================================================================

Q001. Retrieve all columns from fact_orders for orders with order_status = 'Delivered'.
Select * from [dbo].[Fact_Orders] where Order_Status='Delivered';

Q002. List all distinct order_status values in fact_orders and count how many orders fall into each status.
Select Order_Status,Count(*) NO from Fact_Orders
Group by Order_Status;

Q003. Retrieve all categories from dim_category sorted alphabetically by category_name.
Select Category_Name from Dim_Category order by 1;

Q004. Find all menu items in dim_menu_item where is_veg = 1 (or True) and base_price is greater than 250.
Select Item_Name as Menu_Item from Dim_Menu_Item
where Is_Veg='True' and Base_price > 250;

Q005. List all cities in dim_city belonging to the 'South' region.
Select City_Name from Dim_City where Region='South';

Q006. Find all zones in dim_zone where is_high_demand_zone = 1 (or True), ordered by zone_name.
Select Zone_Name from Dim_Zone where Is_High_Demand_Zone='True' order by 1;

Q007. Retrieve all active delivery partners (is_active = 1 / True) from dim_delivery_partner with partner_rating >= 4.7.
Select Partner_Name as Delivery_Partner from Dim_Delivery_Partner where Is_Active='True' and Partner_Rating >= 4.7;

Q008. List all payment methods in dim_payment_method that have gateway_fee_pct = 0.
Select Method_Name as Payment_Method from Dim_Payment_Method where Gateway_Fee_Pct = 0;

Q009. Calculate the total net_order_amount, average net_order_amount, minimum net_order_amount, and maximum net_order_amount across all 'Delivered' orders.
Select Sum(Net_Order_Amount) as net_order_amount,
Avg(Net_Order_Amount) as average_net_order_amount,
Min(Net_Order_Amount) as minimum_net_order_amount,
Max(Net_Order_Amount) as maximum_net_order_amount from Fact_Orders
where Order_Status='Delivered';

Q010. Count the total number of rows in fact_order_items and calculate the sum of quantity and item_total_amount.
Select Count(*) TNR,Sum(Quantity) as Quantity,Sum(Item_Total_Amount) as Item_Total_Amount from Fact_Order_Items;

Q011. Find all customers in dim_customer who signed up in the year 2025 based on signup_date.
Select Customer_Name,Signup_Date from Dim_Customer where Year(Signup_Date)=2025;

Q012. List all membership tiers in dim_membership with subscription_fee > 0, ordered from highest to lowest fee.
Select Tier_Name,Subscription_Fee from Dim_Membership where Subscription_Fee > 0 order by 2 desc;

Q013. Retrieve all restaurants in dim_restaurant with rating >= 4.5 and is_pure_veg = 1 (or True).
Select Restaurant_Name from Dim_Restaurant where Rating >=4.5 and Is_Pure_Veg='True';

Q014. Find all cuisines in dim_cuisine where avg_prep_time_mins is between 15 and 25 minutes inclusive.
Select Cuisine_Name from Dim_Cuisine where Avg_Prep_Time_Mins between 15 and 25;

Q015. List all vehicle types in dim_vehicle_type with fuel_category = 'Electric Scooter' or max_speed_kmph >= 50.
Select Model_Name from Dim_Vehicle_Type where Fuel_Category='Electric Scooter' or Max_Speed_Kmph >=50;

Q016. Count how many orders in fact_orders have rider_tip > 0 and calculate the total tips collected.
Select Count(*) NO,Sum(Rider_Tip) as Total_Tips from Fact_Orders where Rider_Tip > 0;

Q017. Find all rows in fact_order_items where customization_note is NULL (or empty), and count how many have non-null notes.
SELECT *
FROM Fact_Order_Items
WHERE Customization_Note IS NULL OR Customization_Note = '';

SELECT COUNT(*) AS [Non-Null-Notes]
FROM Fact_Order_Items
WHERE Customization_Note IS NOT NULL AND Customization_Note <> '';

Q018. List the top 10 orders in fact_orders by gross_food_amount descending.
Select Order_Id,Gross_Food_Amount from (
Select Order_Id,Gross_Food_Amount,Dense_Rank () over (Order by Gross_Food_Amount desc) DR from Fact_Orders) as A
where DR <=10
Order by 2 desc;

Q019. Retrieve all dates from dim_date where is_weekend = 1 (or True) or is_festival_or_event = 1 (or True).
Select Full_Date from Dim_Date where Is_Weekend = 'True' or Is_Festival_Or_Event = 'True';

Q020. Calculate the average distance_km, average prep_time_mins, and average total_delivery_mins for 'Delivered' orders.
Select Avg(Distance_KM) Avg_Distance_KM,
Avg(Prep_Time_Mins) as Avg_Prep_Time_Mins,
Avg(Total_Delivery_Mins) as Avg_Total_Delivery_Mins from Fact_Orders
where Order_Status = 'Delivered';

Q021. Join fact_orders and dim_payment_method to list each order_id, order_status, net_order_amount, method_name, and payment_category.
Select Order_Id,Order_Status,Net_Order_Amount,Method_Name,Payment_Category from Dim_Payment_Method A join Fact_Orders B
on A.Payment_Method_ID=B.Payment_Method_ID;

Q022. Join fact_order_items and dim_menu_item to show order_item_id, order_id, item_name, quantity, unit_price, and item_total_amount.
Select Order_Item_ID,Order_ID,Item_Name,Quantity,Unit_Price,Item_Total_Amount from Fact_Order_Items A join Dim_Menu_Item B on A.Menu_Item_Id=B.Menu_Item_Id;

Q023. Join dim_zone and dim_city to display zone_id, zone_name, pincode, city_name, state, and region.
Select Zone_ID,Zone_Name,Pincode,City_Name,State,Region from Dim_City A join Dim_Zone B on A.City_ID=B.City_ID;

Q024. Join dim_restaurant and dim_cuisine to list each restaurant_name, cuisine_name, rating, and commission_pct.
Select Restaurant_Name,Cuisine_Name,Rating,Commission_Pct from Dim_Restaurant A join Dim_Cuisine B on A.Cuisine_ID=B.Cuisine_ID;

Q025. Join dim_customer and dim_membership to show customer_name, email, tier_name, and extra_discount_pct.
Select Customer_Name,Email,Tier_Name,Extra_Discount_Pct from Dim_Membership A join Dim_Customer B on A.Membership_ID=B.Membership_ID;

Q026. Join dim_delivery_partner and dim_vehicle_type to display partner_name, partner_rating, model_name, fuel_category, and per_km_allowance_inr.
Select Partner_Name as Delivery_Partner_Name,Partner_Rating,Model_Name,Fuel_Category,Per_Km_Allowance_Inr from Dim_Vehicle_Type A join Dim_Delivery_Partner B
on A.Vehicle_Type_ID=B.Vehicle_Type_ID;

Q027. Group fact_orders by payment_method_id to find total net_order_amount and order count per payment method.
Select A.Payment_Method_ID,Sum(Net_Order_Amount) as Total_Net_Order_Amount,Count(*) Order_Count from Fact_Orders A join Dim_Payment_Method B on
A.Payment_Method_ID=B.Payment_Method_ID
Group by A.Payment_Method_ID;

Q028. Group fact_order_items by customization_note (handling NULLs cleanly) and filter with HAVING to show notes appearing more than once.
Select Customization_Note,Count(*) as Notes from Fact_Order_Items
Where Customization_Note is not null or Customization_Note != ''
Group by Customization_Note
Having Count(*) > 1;

Q029. Calculate total discount_amount and total gst_amount grouped by order_status.
Select Order_Status,Sum(Discount_Amount) Total_Discount_Amount,Sum(GST_Amount) Total_GST_Amount from Fact_Orders
Group by Order_Status

Q030. Find the number of restaurants in dim_restaurant per cuisine_id, showing only cuisines with at least 2 restaurants.
Select A.Cuisine_ID,Count(Restaurant_ID) NR from  Dim_Restaurant A join Dim_Cuisine B on A.Cuisine_ID=B.Cuisine_ID
Group by A.Cuisine_ID
having Count(Restaurant_ID) >=2;


================================================================================
TIER 2: INTERMEDIATE LEVEL (QUESTIONS 31 - 60)
Focus: Multi-table Snowflake Joins, CASE WHEN Conditional Aggregations, String/Date Functions, LEFT JOINs, and Order/Item Economics
================================================================================

Q031. Join fact_orders, dim_restaurant, dim_zone, and dim_city to calculate total net_order_amount and delivered order count by city_name and region.
Select Region,City_Name,Sum(Net_Order_Amount) Total_Net_Order_Amount,
Count(*) OC from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
join Dim_Zone C on B.Zone_ID=C.Zone_ID 
join Dim_City D on C.City_Id=D.City_Id
Where Order_Status='Delivered'
Group by Region,City_Name;

Q032. Calculate average prep_time_mins, average total_delivery_mins, and average implied transit time (total_delivery_mins - prep_time_mins) by city_name for 'Delivered' orders.
Select City_Name,Avg(Prep_Time_Mins) Avg_Prep_Time_Mins,Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins,
Avg(Total_Delivery_Mins-Prep_Time_Mins) Avg_implied_transit_time from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
join Dim_Zone C on B.Zone_ID=C.Zone_ID 
join Dim_City D on C.City_Id=D.City_Id
Where Order_Status='Delivered'
Group by City_Name;

Q033. Join fact_order_items, dim_menu_item, and dim_category to compute total item_total_amount and total quantity by category_name and meal_slot_preference.
Select Category_Name,Meal_Slot_Preference,Sum(Item_Total_Amount) Total_Item_Total_Amount,
Sum(Quantity) Total_Quantity from Fact_Order_Items A join Dim_Menu_Item B on A.Menu_Item_Id=B.Menu_Item_Id
join Dim_Category C on B.Category_ID=C.Category_ID
Group by Category_Name,Meal_Slot_Preference;

Q034. Using CASE WHEN, pivot fact_orders counts by order_status ('Delivered', 'Cancelled', 'Returned') on a single row per date_id joined to dim_date (full_date).
SELECT
    B.Full_Date,
    SUM(CASE WHEN A.Order_Status = 'Delivered' THEN 1 ELSE 0 END) AS Delivered_Count,
    SUM(CASE WHEN A.Order_Status = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled_Count,
    SUM(CASE WHEN A.Order_Status = 'Returned'  THEN 1 ELSE 0 END) AS Returned_Count
FROM Fact_Orders A
JOIN Dim_Date B
    ON A.Date_ID = B.Date_ID
GROUP BY B.Full_Date
ORDER BY B.Full_Date;

Q035. Join fact_orders and dim_payment_method to calculate total net_order_amount and estimated gateway fee (net_order_amount * gateway_fee_pct / 100.0) by payment_category and provider_type.
SELECT
    B.Payment_Category,
    B.Provider_Type,
    SUM(A.Net_Order_Amount) AS Total_Net_Order_Amount,
    SUM(A.Net_Order_Amount * B.Gateway_Fee_Pct / 100.0) AS Estimated_Gateway_Fee
FROM Fact_Orders A
JOIN Dim_Payment_Method B
    ON A.Payment_Method_ID = B.Payment_Method_ID
GROUP BY B.Payment_Category, B.Provider_Type;

Q036. Compare average base_price of menu items (dim_menu_item) across pure-veg (is_pure_veg = 1) vs. non-pure-veg restaurants (dim_restaurant).
Select 
(Select Avg(Base_price)  from Dim_Menu_Item A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID  where B.Is_Pure_Veg='True') as PVBP,
(Select Avg(Base_price)  from Dim_Menu_Item A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID  where B.Is_Pure_Veg='False') as NVBP;

Q037. Join dim_delivery_partner, dim_vehicle_type, and fact_orders to calculate total distance_km and estimated fuel allowance (distance_km * per_km_allowance_inr) per fuel_category on 'Delivered' orders.
Select Fuel_Category,Sum(Distance_KM)  Total_Distance_KM,
Sum(Distance_KM * Per_Km_Allowance_Inr) Estimated_Fuel_Allowance from Fact_Orders A join
Dim_Delivery_Partner B on A.Delivery_Partner_ID=B.Delivery_Partner_ID
Join Dim_Vehicle_Type C on B.Vehicle_Type_ID=C.Vehicle_Type_ID
where Order_Status = 'Delivered'
Group by Fuel_Category;

Q038. Find all dim_menu_item records that have never appeared in fact_order_items using a LEFT JOIN and IS NULL check.
Select A.Menu_Item_Id from Dim_Menu_Item A left join Fact_Order_Items B on A.Menu_Item_Id=B.Menu_Item_Id
where B.Menu_Item_Id is null ;

Q039. Find all dim_delivery_partner or dim_restaurant records that have zero orders in fact_orders.
Select A.Delivery_Partner_ID from [dbo].[Dim_Delivery_Partner] A left join Fact_Orders B on A.Delivery_Partner_ID=B.Delivery_Partner_ID
where B.Delivery_Partner_ID is null;

Select A.Restaurant_ID from [dbo].[Dim_Restaurant] A left join Fact_Orders B on A.Restaurant_ID=B.Restaurant_ID
where B.Restaurant_ID is null;

Q040. Categorize 'Delivered' orders into distance buckets (< 3 km, 3-7 km, > 7 km) using CASE and calculate average total_delivery_mins and average delivery_fee per bucket.
Select case when Distance_KM < 3 then '<3 KM' when Distance_KM between 3 and 7 then '3-7 KM' else '>7 KM' end as Distance_Bucket,
Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins,
Avg(Delivery_Fee) Avg_Delivery_Fee from Fact_Orders 
where Order_Status='Delivered'
Group by case when Distance_KM < 3 then '<3 KM' when Distance_KM between 3 and 7 then '3-7 KM' else '>7 KM' end;

Q041. Categorize 'Delivered' orders into delivery speed tiers (Fast <= 35 mins, Standard 36-55 mins, Slow > 55 mins) and compare average customer_rating across each tier.
Select Case when Total_Delivery_Mins <=35 Then 'Fast' when Total_Delivery_Mins between 36 and 55 then 'Standard'
else 'Slow' End Tier,Avg(Customer_Rating) Avg_Customer_Rating from Fact_Orders
Where Order_Status='Delivered'
Group by Case when Total_Delivery_Mins <=35 Then 'Fast' when Total_Delivery_Mins between 36 and 55 then 'Standard'
else 'Slow' End;

Q042. Extract the order hour from order_timestamp in fact_orders and group orders into meal periods (Breakfast < 11, Lunch 11-15, Snacks/Evening 16-18, Dinner 19-22, Late Night > 22 or < 6).
Select case when Datepart(hh,Order_Timestamp) < 11 then 'Breakfast' when Datepart(hh,Order_Timestamp) between 11 and 15 then 'Lunch'
when Datepart(hh,Order_Timestamp) between 16 and 18 then 'Snacks/Evening'
when Datepart(hh,Order_Timestamp) between 19 and 22 then 'Dinner'
when Datepart(hh,Order_Timestamp) > 22 or Datepart(hh,Order_Timestamp) <6 then 'Late_Night' else 'Other' end Meal_Period,Count(*) NO from  
Fact_Orders
Group by case when Datepart(hh,Order_Timestamp) < 11 then 'Breakfast' when Datepart(hh,Order_Timestamp) between 11 and 15 then 'Lunch'
when Datepart(hh,Order_Timestamp) between 16 and 18 then 'Snacks/Evening'
when Datepart(hh,Order_Timestamp) between 19 and 22 then 'Dinner'
when Datepart(hh,Order_Timestamp) > 22 or Datepart(hh,Order_Timestamp) <6 then 'Late_Night' else 'Other' end;

Q043. Join fact_orders and dim_customer to calculate total spend (net_order_amount) and average customer_rating per customer.
Select Customer_Name,Sum(Net_Order_Amount) Total_Spend,
Avg(Customer_Rating) Avg_Customer_Rating from Fact_Orders A join Dim_Customer B on A.Customer_id=B.Customer_id
Group by Customer_Name;

Q044. Join fact_orders, dim_customer, and dim_membership to compare average discount_amount and average delivery_fee across membership tiers (tier_name).
Select Tier_Name,Avg(Discount_Amount) Avg_Discount_Amount,Avg(Delivery_Fee) Avg_Delivery_Fee from Fact_Orders A join Dim_Customer B on A.Customer_id=B.Customer_id
Join Dim_Membership C on B.Membership_ID=C.Membership_ID
Group by Tier_Name;

Q045. Check whether orders placed by customers with free_delivery_limit in dim_membership actually have delivery_fee = 0 or non-zero delivery_fee.
Select Customer_Name,Order_Id,Free_Delivery_Limit,Delivery_Fee,Case when Delivery_Fee = 0 then 'Zero Delivery Fee' else 'Non Zero Delivery Fee' end as 'Delivery Type'
From Fact_Orders A join Dim_Customer B on A.Customer_id=B.Customer_id
Join Dim_Membership C on B.Membership_ID=C.Membership_ID
Order by 1,2;

Q046. Join fact_order_items, fact_orders, dim_restaurant, and dim_cuisine to find total revenue (item_total_amount) and average unit_price per cuisine_name.
Select Cuisine_Name,Sum(Item_Total_Amount) Total_Revenue,
Avg(Unit_Price) Avg_Unit_Price from Fact_Orders A join Fact_Order_Items B on A.Order_ID=B.Order_ID
 join Dim_Restaurant C on A.Restaurant_ID=C.Restaurant_ID
 Join Dim_Cuisine D on C.Cuisine_ID=D.Cuisine_ID
 Group by Cuisine_Name;

Q047. Calculate each restaurants commission_pct (dim_restaurant) alongside its total gross_food_amount and estimated commission earned (gross_food_amount * commission_pct / 100.0) on 'Delivered' orders.
Select A.Restaurant_ID,Restaurant_Name,Sum(Gross_Food_Amount) Total_Gross_Food_Amount,
Sum((Gross_Food_Amount * Commission_Pct)/100) Estimated_Commission_Earned from Fact_Orders A join Dim_Restaurant B on 
A.Restaurant_ID=B.Restaurant_ID
where Order_Status = 'Delivered'
Group by A.Restaurant_ID,Restaurant_Name
order by 4 desc;

Q048. Join fact_orders and dim_zone (via dim_restaurant.zone_id) to compare average total_delivery_mins and order volume between high-demand zones (is_high_demand_zone = 'True') and standard zones.
Select B.Zone_ID,Zone_Name,Case when Is_High_Demand_Zone = 'True' then 'High_Demand_Zone' else 'Standard_Zone' end Zone_Type,Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins,
Count(*) Order_Volume from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
join Dim_Zone C on B.Zone_ID=C.Zone_ID
Group by B.Zone_ID,Zone_Name,Case when Is_High_Demand_Zone = 'True' then 'High_Demand_Zone' else 'Standard_Zone' end;

Q049. Find the average customer_rating per delivery_partner_id and compare it to the partners partner_rating in dim_delivery_partner.
Select A.Delivery_Partner_ID, Avg(Customer_Rating) Avg_Customer_Rating,Avg(Partner_Rating) Avg_Partner_Rating, 
Avg(Customer_Rating)-Avg(Partner_Rating) Comparsion
from Fact_Orders A join Dim_Delivery_Partner B 
on A.Delivery_Partner_ID=B.Delivery_Partner_ID
Group by A.Delivery_Partner_ID;

Q050. Group fact_orders by day_of_week and is_weekend (dim_date) to see which day of the week generates the highest net_order_amount and highest rider_tip.
Select Day_Of_Week,Is_Weekend,Number_Orders,Net_Order_Amount,DRNOA,Rider_Tip,DRRT from (
Select *,Dense_Rank () Over (Order by Net_Order_Amount desc) DRNOA,Dense_Rank() Over (Order by Rider_Tip desc) DRRT from  (
Select Day_Of_Week,Is_Weekend,Sum(Net_Order_Amount) Net_Order_Amount,
Sum(Rider_Tip) Rider_Tip,Count(*) Number_Orders from Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID
Group by Day_Of_Week,Is_Weekend) as A) as B
where DRNOA =1 and DRRT =1
Order by 4 desc,6 desc;

Q051. Calculate the discount rate (discount_amount / NULLIF(gross_food_amount, 0)) per order and find the average discount rate by payment_category.
Select Order_Id,((Discount_Amount/Nullif (Gross_Food_Amount,0))*100) 'Discount_Rate (%)' from Fact_Orders; 
Select Payment_Category,(Avg ((Discount_Amount/Nullif (Gross_Food_Amount,0))) *100) 'Avg_Discount_Rate (%)'
from Fact_Orders A join Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Group by Payment_Category;

Q052. Identify orders where delivery_fee = 0 on 'Delivered' orders and calculate how much gross_food_amount those orders had.
Select Order_Id,Gross_Food_Amount from Fact_Orders
where (Delivery_Fee = 0)
and Order_Status = 'Delivered';

Q053. Join fact_orders and dim_date to compare average net_order_amount and order count on festival/event days (is_festival_or_event = True) vs. non-festival days.
Select Case when Is_Festival_Or_Event = 'True' then 'Festival_Event_Days' else 'Non_Festival_Event_Days' End as Day,
Avg(Net_Order_Amount) Avg_Net_Order_Amount,
Count(*) NO from Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID
Group by Case when Is_Festival_Or_Event = 'True' then 'Festival_Event_Days' else 'Non_Festival_Event_Days' End;

Q054. Calculate total packaging_charge collected per restaurant_name and compare it against cost_for_two in dim_restaurant.
Select Restaurant_Name,Sum(Packaging_Charge) Packaging_Charge,
Sum(Cost_For_Two) Cost_For_Two,(Sum(Cost_For_Two)-Sum(Packaging_Charge)) Comparsion from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Group by Restaurant_Name;

Q055. Group dim_customer by email domain (everything after '@' in email) and count customers per domain.
Select Substring(Email,Charindex('@',Email)+1,Len(Email)) Domian,Count(*) 'Num-Cust/Domain' from Dim_Customer
Group by Substring(Email,Charindex('@',Email)+1,Len(Email)); 
/**
Select Email,Substring(Email,Charindex('@',Email)+1,Len(Email)) , 
Len(Email),Charindex('@',Email) CHIN from Dim_Customer
**/

Q057. Find all dim_delivery_partner records who joined before '2024-06-01' and check their delivered order count and average total_delivery_mins.
Select Partner_Name as Delivery_Partner_Name,Count(*) Delivered_Orders,Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins
from Fact_Orders A join Dim_Delivery_Partner B on A.Delivery_Partner_ID=B.Delivery_Partner_ID
Where Order_Status = 'Delivered' and Joining_Date < '2024/06/01'
Group by Partner_Name
Order by 2 desc,3 desc;

Q058. Calculate the share of net_order_amount coming from each payment_method_id as a percentage of total net_order_amount using a subquery or CTE.
With CTE2 as (Select Payment_Method_ID,Sum(Net_Order_Amount) Net_Order_Amount from Fact_Orders
Group by Payment_Method_ID),
CTE1 as (Select  Sum(Net_Order_Amount) Total_Net_Order_Amount from Fact_Orders)

Select *,((Net_Order_Amount/Total_Net_Order_Amount) * 100) as '% Of Total_Net_Order_Amount' from CTE2 cross join CTE1
Order by 4 desc;

Q059. Find all dim_vehicle_type models where per_km_allowance_inr is above the overall average per_km_allowance_inr.
With CTE2 as (Select Avg(Cast(Per_Km_Allowance_Inr as decimal (10,2))) Avg_Per_Km_Allowance_Inr from Dim_Vehicle_Type),
CTE1 as (Select Vehicle_Type_ID,Per_Km_Allowance_Inr from Dim_Vehicle_Type)
Select * from CTE1 cross join CTE2 where CTE1.Per_Km_Allowance_Inr > CTE2.Avg_Per_Km_Allowance_Inr
Order by 2 desc;

Q060. Summarize fact_orders by order_status showing order count, total gross_food_amount, total discount_amount, and total net_order_amount.
Select Order_Status,Count(*) OC,Sum(Gross_Food_Amount) Total_Gross_Food_Amount,
Sum(Discount_Amount) Total_Discount_Amount,
Sum(Net_Order_Amount) Total_Net_Order_Amount from Fact_Orders
Group by Order_Status
Order by 1 desc,2 desc,3 desc;


================================================================================
TIER 3: UPPER-INTERMEDIATE LEVEL (QUESTIONS 61 - 90)
Focus: CTEs, ROW_NUMBER(), RANK(), DENSE_RANK(), LAG(), LEAD(), Running Totals (SUM() OVER), Rolling Averages (AVG() OVER), and NTILE()
================================================================================

Q061. Using a CTE and SUM() OVER (ORDER BY full_date), compute daily net_order_amount and cumulative running net_order_amount across dim_date.
With CTE as (Select Full_Date,SUM(Net_Order_Amount) 'Daily_Net_Order_Amount' from Dim_Date A Join Fact_Orders B on A.Date_ID=B.Date_ID
Group By Full_Date)

Select Full_Date,Daily_Net_Order_Amount,Sum(Daily_Net_Order_Amount) Over (Order by Full_Date Rows between unbounded preceding and current row) Cumilative_Running_Net_Order_Amount from CTE;

Q062. Using LAG(net_order_amount, 1) OVER (ORDER BY full_date), calculate day-over-day absolute change and day-over-day percentage change in net_order_amount.
With CTE as (Select Full_Date,SUM(Net_Order_Amount) 'Daily_Net_Order_Amount' from Dim_Date A Join Fact_Orders B on A.Date_ID=B.Date_ID
Group By Full_Date),
CTE2 as (
Select *,Lag(Daily_Net_Order_Amount) Over (Order by Full_Date) Prev_Day_Daily_Net_Order_Amount from CTE)
Select Full_Date,Daily_Net_Order_Amount,Prev_Day_Daily_Net_Order_Amount,(Daily_Net_Order_Amount-nullif(Prev_Day_Daily_Net_Order_Amount,0)) Absolute_Change,
(((Daily_Net_Order_Amount-Nullif(Prev_Day_Daily_Net_Order_Amount,0))/nullif(Prev_Day_Daily_Net_Order_Amount,0))*100) 'Day_Over_Day_Change (%)' from CTE2;

Q063. Using AVG(net_order_amount) OVER (ORDER BY full_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), calculate a 3-day rolling average of daily revenue.
With CTE as (Select Full_Date,Sum(Net_Order_Amount) Daily_Net_Order_Amount from Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID
Group by Full_Date)
Select *,Avg(Daily_Net_Order_Amount) over (Order by Full_Date rows between 2 preceding and current row) as '3-Day Rolling Average' from CTE;

Q064. Rank restaurants within each city_name by total delivered net_order_amount using DENSE_RANK(), and return the top 2 restaurants per city.
Select * from (
Select *,Dense_Rank () Over (Partition by City_Name Order by Total_Net_Order_Amount Desc) Rank from (
Select City_Name,Restaurant_Name,Sum(Net_Order_Amount) Total_Net_Order_Amount from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
join  Dim_Zone C on B.Zone_ID=C.Zone_ID join Dim_City D on C.City_Id=D.City_Id
Where Order_Status='Delivered'
Group by City_Name,Restaurant_Name) as A) as A
where Rank in (1,2)
Order by 1;

Q065. Rank delivery partners within each fuel_category by total distance_km delivered using RANK().
Select *,Rank () Over (Partition by Fuel_Category Order by Total_Distance_KM desc) Rank from (
Select Fuel_Category,Partner_Name as Delivery_Partner_Name,Sum(Distance_KM) Total_Distance_KM from Fact_Orders A join Dim_Delivery_Partner B on A.Delivery_Partner_ID=B.Delivery_Partner_ID
Join Dim_Vehicle_Type C on B.Vehicle_Type_ID=C.Vehicle_Type_ID
Group by Fuel_Category,Partner_Name) as A;

Q066. Using ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_timestamp, order_id), number each customer's orders chronologically and flag each customer's first order vs. repeat orders.
With CTE as (Select *,Case when RN=1 then 'First Order' else 'Repeat Order' end as Flag from (
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,Row_Number () over (Partition by  Customer_ID Order by Order_Timestamp,Order_Id) RN from Fact_Orders) as a)
Select Customer_ID,Flag,Count(*) NO from CTE
Group by Customer_ID,Flag 
order by 1,2;

With CTE1 as (Select *,Case when RN=1 then 'First Order' else 'Repeat Order' end as Flag from (
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,Row_Number () over (Partition by  Customer_ID Order by Order_Timestamp,Order_Id) RN from Fact_Orders) as a)
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,Flag from CTE1;

Q067. Compare average net_order_amount, average discount_amount, and average customer_rating between first orders and repeat orders (from Q066).
With CTE as (Select *,Case when RN=1 then 'First Order' else 'Repeat Order' end as Flag from (
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,Discount_Amount,Customer_Rating,Row_Number () over (Partition by  Customer_ID Order by Order_Timestamp,Order_Id) RN from Fact_Orders) as a)
Select Flag,Avg(Net_Order_Amount) Avg_Net_Order_Amount,
Avg(Discount_Amount) Avg_Discount_Amount,
Avg(Customer_Rating) Avg_Customer_Rating from CTE Group by Flag;


Q068. Using LEAD(order_timestamp) OVER (PARTITION BY customer_id ORDER BY order_timestamp), calculate the time gap (in hours or days) between consecutive orders for each customer.
Select *,datediff(hh,Order_Timestamp,Next_Order_Timestamp) 'Time-Gap (Hrs)' from (
Select Customer_ID,Order_Id,Order_Timestamp,Lead(Order_Timestamp) over (Partition by Customer_ID order by Order_Timestamp) Next_Order_Timestamp from Fact_Orders) as A;

Select *,datediff(dd,Order_Timestamp,Next_Order_Timestamp) 'Time-Gap (days)' from (
Select Customer_ID,Order_Id,Order_Timestamp,Lead(Order_Timestamp) over (Partition by Customer_ID order by Order_Timestamp) Next_Order_Timestamp from Fact_Orders) as A;

Q069. For each zone_id, compute each 'Delivered' order's total_delivery_mins alongside the zone's average delivery time (AVG() OVER (PARTITION BY zone_id)) and the variance from the zone average.
With CTE as(
Select Zone_ID,Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Where Order_Status='Delivered'
Group by Zone_ID)
Select CTE.Zone_ID,Order_Id,Cast(Total_Delivery_Mins as decimal(10,2)) as Total_Delivery_Mins,cast(Avg_Total_Delivery_Mins as decimal(10,2)) as Avg_Total_Delivery_Mins,
((Cast(Total_Delivery_Mins as decimal(10,2))-cast(Avg_Total_Delivery_Mins as decimal(10,2)))/cast(Avg_Total_Delivery_Mins as decimal(10,2))) as Variance 
 from  Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
join CTE on CTE.Zone_ID=B.Zone_ID
Where Order_Status='Delivered';

Q070. Flag 'Delivered' orders whose total_delivery_mins exceeds 1.20 * AVG(total_delivery_mins) OVER (PARTITION BY zone_id) as 'SLA_BREACH' vs. 'ON_TIME'.
With CTE as (Select Zone_ID,Order_Id,Total_Delivery_Mins,Avg(Total_Delivery_Mins) over (Partition by Zone_ID) Avg_Total_Delivery_Mins from  Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Where Order_Status='Delivered'),
CTE1 as (
Select *,(1.20 * Avg_Total_Delivery_Mins) as '1.20 * Avg_Total_Delivery_Mins' from CTE)
Select *,case when Total_Delivery_Mins > [1.20 * Avg_Total_Delivery_Mins]  then 'SLA_BREACH' else 'ON_TIME' end as Flag from CTE1
Order by 1,2;

Q071. Using NTILE(4) OVER (ORDER BY net_order_amount DESC) on 'Delivered' orders, segment orders into 4 spend quartiles and report average gross_food_amount, discount_amount, and rider_tip per quartile.
Select Quartile,Avg(Gross_Food_Amount) Avg_Gross_Food_Amount,Avg(Discount_Amount) Avg_Discount_Amount,Avg(Rider_Tip) Avg_Rider_Tip from (
Select Order_Id,Gross_Food_Amount,Discount_Amount,Rider_Tip,NTILE(4) OVER (ORDER BY net_order_amount DESC) as Quartile from Fact_Orders 
where Order_Status = 'Delivered') as A
Group by Quartile;

Q072. Using NTILE(4) OVER (ORDER BY total_net_spend DESC) per customer, identify top-quartile (Quartile 1) high-value customers.
Select * from (
Select *,Dense_Rank () Over (Partition by Customer_ID,[NTILE(4)/Customer_ID] Order by Net_Order_Amount desc) DR from (Select Customer_ID,Order_Id,Net_Order_Amount,NTILE(4) over (Partition by Customer_ID order by Customer_ID,Net_Order_Amount desc) as 'NTILE(4)/Customer_ID' from Fact_Orders) as A) as B
where [NTILE(4)/Customer_ID] = 1 and DR = 1
Order by 1;

Q073. For each category_name, find the highest-priced menu item (dim_menu_item) and compare its base_price to the category average price (AVG(base_price) OVER (PARTITION BY category_id)).
With CTE1 as (
Select * from (
Select Category_Name,B.Category_ID,Item_Name,Base_price,Dense_Rank () Over (Partition by B.Category_ID order by Base_price desc) DR from Dim_Menu_Item A join Dim_Category B 
on A.Category_ID=B.Category_ID) as A
where DR=1),
CTE2 as (Select Category_ID,Avg(Base_price) Avg_Base_price from Dim_Menu_Item
Group by Category_ID)
Select CTE1.Category_ID,CTE1.Category_Name,CTE1.Item_Name,CTE1.Base_price,CTE2.Avg_Base_price,
(CTE1.Base_price-CTE2.Avg_Base_price) as Diff_From_Avg
from CTE1 join CTE2
on CTE1.Category_ID=CTE2.Category_ID
Order by 1 ;

Q074. Compute each restaurant's share (%) of its city's total delivered net_order_amount using SUM(net_order_amount) OVER (PARTITION BY city_id).
With CTE1 as (
Select A.Restaurant_ID,City_ID,Sum(Net_Order_Amount) Total_Net_Order_Amount from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Join Dim_Zone C on B.Zone_ID=C.Zone_ID
Where Order_Status = 'Delivered'
Group by A.Restaurant_ID,City_ID),
CTE2 as (
Select City_ID,Sum(Net_Order_Amount) Total_Net_Order_Amount from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Join Dim_Zone C on B.Zone_ID=C.Zone_ID
Where Order_Status = 'Delivered'
Group by City_ID)

Select CTE1.Restaurant_ID,CTE1.City_ID,CTE1.Total_Net_Order_Amount as Restaurant_Total_Net_Order_Amount,
CTE2.Total_Net_Order_Amount,((CTE1.Total_Net_Order_Amount/CTE2.Total_Net_Order_Amount) * 100) as Restaurant_City_Delivered_Share_Pct from CTE1 join CTE2 on CTE1.City_ID=CTE2.City_ID
Order by 1;

Q075. Compute each payment_method (method_name)'s share (%) of total net_order_amount within its payment_category using SUM() OVER (PARTITION BY payment_category).
With CTE1 as (
Select Payment_Category,Sum(Net_Order_Amount) 'Payment_Category_Total_Net_Order_Amount' from Fact_Orders A join 
Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Group by Payment_Category),
CTE2 as (
Select A.Payment_Method_ID,Method_Name,Payment_Category,Sum(Net_Order_Amount) 'Payment_Method & Payment_Category Net_Order_Amount' from Fact_Orders A join 
Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Group by A.Payment_Method_ID,Method_Name,Payment_Category)
Select CTE2.Payment_Category,CTE2.Method_Name,CTE2.[Payment_Method & Payment_Category Net_Order_Amount],CTE1.[Payment_Category_Total_Net_Order_Amount],
(CTE2.[Payment_Method & Payment_Category Net_Order_Amount]/CTE1.[Payment_Category_Total_Net_Order_Amount]) * 100 as '% of Share'
from CTE2 join CTE1 on CTE2.Payment_Category=CTE1.Payment_Category
Order by 1;

Q076.For each Full_Date, retrieve the earliest and latest order timestamps (Order_Timestamp) along with their respective Net_Order_Amount values by joining Fact_Orders with Dim_Date.
With CTE1 as (
Select Full_Date,Order_Timestamp,Row_Number () over (Partition by Full_Date Order by Order_Timestamp) First,Net_Order_Amount as First_Net_Order_Amount from
Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID),
CTE2 as (Select Full_Date,Order_Timestamp,Row_Number () over (Partition by Full_Date Order by Order_Timestamp desc) Last,Net_Order_Amount as Last_Net_Order_Amount from
Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID)

Select CTE1.Full_Date,CTE1.Order_Timestamp as First_Order_Timestamp,First_Net_Order_Amount,
CTE2.Order_Timestamp as Last_Order_Timestamp,Last_Net_Order_Amount
from CTE1
Join CTE2  on CTE1.Full_Date=CTE2.Full_Date Where First=1 and Last =1
Order by 1;

Q077. Identify the peak revenue day (full_date) for each region ('South', 'West', 'North', etc.) using ROW_NUMBER() or RANK() partitioned by region.
With CTE as (
Select Region,Full_Date,Sum(Net_Order_Amount) Revenue from Fact_Orders A join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
join Dim_Zone C on B.Zone_ID=C.Zone_ID join Dim_Date D on A.Date_ID=D.Date_ID
Join Dim_City E on C.City_ID=E.City_ID
Group by Region,Full_Date),
CTE2 as (
Select *,Row_Number () over (Partition by Region Order by Revenue desc) RN from CTE)
Select Region,Full_Date,Revenue from CTE2 where RN=1;

Q078. For each delivery_partner_id, calculate their rolling 3-order average total_delivery_mins ordered by order_timestamp.
Select Delivery_Partner_ID,Order_Id,Order_Timestamp,Total_Delivery_Mins,
Avg(Total_Delivery_Mins) over (Partition by Delivery_Partner_ID Order by Order_Timestamp rows between 2 preceding and current row) as [3-order Average Total_Delivery_Mins]
From Fact_Orders;

Q079. Find customers whose second order had a higher net_order_amount than their first order using a CTE and LAG() / ROW_NUMBER().
With CTE1 as (
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,
Row_Number () over (Partition by Customer_ID order by Order_Timestamp) RN
from Fact_Orders),
CTE2 as (
Select Customer_ID,Order_Id,Order_Timestamp,RN,Net_Order_Amount as First_Net_Order_Amount,Lead(Net_Order_Amount) over (Partition by Customer_ID Order by Order_Timestamp) Second_Order_Amount from (
Select * from CTE1 where RN in (1,2)) as A
where RN in (1,2))
Select Customer_ID,First_Net_Order_Amount,Second_Order_Amount from CTE2
Where RN=1 and (Second_Order_Amount > First_Net_Order_Amount);

Q080. Calculate the cumulative percentage of net_order_amount across full_date (Pareto-style cumulative revenue share).
With CTE1 as (
Select Full_Date,Sum(Net_Order_Amount) Net_Order_Amount from Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID
Group by Full_Date),
CTE2 as (Select Sum(Net_Order_Amount) as Cumulative_Net_Order_Amount from Fact_Orders),
CTE3 as (Select * from CTE1 cross Join CTE2)
Select *,Sum([% of Net_Order_Amount With respect to Cumulative_Net_Order_Amount]) over (Order by Full_Date rows between unbounded preceding and current row) [Cumulative %] from (
Select *,(Net_Order_Amount/Cumulative_Net_Order_Amount) * 100 as [% of Net_Order_Amount With respect to Cumulative_Net_Order_Amount]  from CTE3
) as A;

Q081. Rank cuisine_names by total item_total_amount from fact_order_items using DENSE_RANK() and show the difference from the #1 cuisine.
With CTE1 as (Select *, Dense_Rank () over (Order by Item_Total_Amount Desc) DR from (
Select Cuisine_ID,Sum(Item_Total_Amount) Item_Total_Amount from Fact_Orders A join Fact_Order_Items B on A.Order_ID=B.Order_ID
Join Dim_Restaurant C on A.Restaurant_ID=C.Restaurant_ID
Group by Cuisine_ID) as A),
CTE2 as (
Select Item_Total_Amount from CTE1 where DR = 1)
Select Cuisine_ID,Dense_Rank () over (Order by CTE1.Item_Total_Amount Desc) Cusine_Rank,CTE1.Item_Total_Amount as Cusine_Total_Amount,
CTE2.Item_Total_Amount as 'Top_Cusine_Total_Amount' ,(CTE2.Item_Total_Amount-CTE1.Item_Total_Amount) as Diff_from_Top_Cusine_Total_Amount from CTE1 cross join CTE2;

Q082. For each city_name, find the restaurant with the highest rating (breaking ties by highest net_order_amount) using ROW_NUMBER().
With CTE1 as(
Select City_Name as [City_Name (Based on Rating)],Restaurant_Name as Top_Rated_Restaurant,Rating from (
Select City_Name,Restaurant_Name,Rating,Row_Number() over (Partition by City_Name Order by Rating Desc) Row_Num
From Dim_Restaurant A join Dim_Zone B on A.Zone_ID=B.Zone_ID
Join Dim_City C on B.City_ID=C.City_ID) as A
Where Row_Num=1),
CTE2 as (
Select City_Name,Restaurant_Name,Sum(Net_Order_Amount) as Net_Order_Amount From Dim_Restaurant A join Dim_Zone B on A.Zone_ID=B.Zone_ID
Join Dim_City C on B.City_ID=C.City_ID  Join Fact_Orders D on A.Restaurant_ID=D.Restaurant_ID
Group by City_Name,Restaurant_Name)

Select * from (
Select CTE1.[City_Name (Based on Rating)],CTE1.Top_Rated_Restaurant,Rating,
CTE2.Net_Order_Amount from CTE1 join CTE2 on CTE1.[City_Name (Based on Rating)] = CTE2.City_Name
and CTE1.Top_Rated_Restaurant=CTE2.Restaurant_Name) as A
Order by 1;

Q083. Compare each order's prep_time_mins against the cuisine's benchmark avg_prep_time_mins (dim_cuisine) and compute the prep-time overrun (prep_time_mins - avg_prep_time_mins).
With CTE1 as (Select Cuisine_ID,Avg(Prep_Time_Mins) Cusine_Avg_Prep_Time_Mins From Fact_Orders A join Dim_Restaurant B 
on A.Restaurant_ID=B.Restaurant_ID
Group by Cuisine_ID),
CTE2 as (
Select Order_Id,Cuisine_ID,Prep_Time_Mins From Fact_Orders A join Dim_Restaurant B 
on A.Restaurant_ID=B.Restaurant_ID)
Select * from (
Select CTE2.*,CTE1.Cusine_Avg_Prep_Time_Mins ,(CTE2.Prep_Time_Mins-CTE1.Cusine_Avg_Prep_Time_Mins) as [Prep_Time_Overrun_Mins]
from CTE2 join CTE1 on CTE2.Cuisine_ID=CTE1.Cuisine_ID) as A
Order by 1;

Q084. Using a CTE, find the top 3 menu_item_ids by quantity sold and calculate what percentage of total quantity across all items they represent.
With CTE as (Select Sum(Quantity) Total_Quantity_Sold from Fact_Order_Items),
CTE2 as (
Select Item_Rank,Menu_Item_Id,Menu_Item_Quantity from (
Select *,Dense_Rank () over (Order by Menu_Item_Quantity Desc) Item_Rank from (
Select Menu_Item_Id,Sum(Quantity) Menu_Item_Quantity from Fact_Order_Items
Group by Menu_Item_Id) as A) as B
Where Item_Rank <= 3)
Select *,Cast((Cast(Menu_Item_Quantity as Decimal(5,2))/Cast(Total_Quantity_Sold as Decimal(5,2))) * 100 as Decimal(3,2)) [% from Total_Quantity_Sold With Menu_Item_Quantity]
from CTE2 Cross join CTE;

Q085. Calculate a 5-day moving sum of net_order_amount and discount_amount across dim_date to smooth daily fluctuations.
Select *,Sum(Net_Order_Amount) over (order by Full_Date rows between 4 preceding and current row) [5-Day Moving Net_Order_Amount],
Sum(Discount_Amount) over (order by Full_Date rows between 4 preceding and current row) [5-Day Moving Discount_Amount] from (
Select Full_Date,Sum(Net_Order_Amount) Net_Order_Amount,Sum(Discount_Amount) Discount_Amount
From Fact_Orders A join Dim_Date B on A.Date_ID=B.Date_ID
Group by Full_Date) as A;

Q086. For each customer_id, calculate their cumulative spend over time (SUM(net_order_amount) OVER (PARTITION BY customer_id ORDER BY order_timestamp)) and find the order at which they crossed 1,000 INR in cumulative spend.
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,Cumulative_Spend from (
Select *,Row_Number () Over (Partition by Customer_ID Order by Order_Timestamp) RN from (
Select Customer_ID,Order_Id,Order_Timestamp,Net_Order_Amount,Sum(Net_Order_Amount) over (Partition by Customer_ID  Order by Order_Timestamp rows between unbounded preceding and current row) Cumulative_Spend from 
Fact_Orders) as A
Where Cumulative_Spend > 1000 ) as A
where RN=1;

Q087. Using LAG(order_status) OVER (PARTITION BY customer_id ORDER BY order_timestamp), check if a customer's prior order was 'Cancelled' or 'Returned' and see if their next order had a discount or tip.
Select *,
 Case when (Next_Order_Discount_Amount > 0 or Next_Order_Rider_Tip  > 0) Then 'Yes' else 'No' end as [Next_Order_Had_Discount_Or_Tip] from (
Select Customer_ID,Order_Id,Order_Timestamp,Order_Status,Discount_Amount as Current_Order_Discount_Amount,
Rider_Tip as Current_Order_Rider_Tip,Lag(Order_Status) Over (Partition by Customer_ID Order by Order_Timestamp) Prior_Order, 
Isnull(Lead(Discount_Amount) Over (Partition by Customer_ID Order by Order_Timestamp),0) Next_Order_Discount_Amount,
Isnull(Lead(Rider_Tip) Over (Partition by Customer_ID Order by Order_Timestamp),0) Next_Order_Rider_Tip
From Fact_Orders) as A
Where Prior_Order in ('Cancelled','Returned');

Q088. Rank zones (zone_name) within each city_name by average customer_rating using DENSE_RANK().
Select * from (
Select *,Dense_Rank () over (Partition by City_Name Order by Avg_Customer_Rating desc) DR from (
Select Zone_Name,City_Name,Avg(Customer_Rating) Avg_Customer_Rating from Fact_Orders A
Join Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Join Dim_Zone C on B.Zone_ID=C.Zone_ID
Join Dim_City D on C.City_Id=D.City_Id
Group by Zone_Name,City_Name) as A) as B
Order by 1,2;

Q089. Calculate the date-over-date change in customer_rating average across full_date.
Select *,(Avg_Customer_Rating-Prev_Avg_Cust_Rating) [date-over-date change] from (
Select Full_Date,Avg_Customer_Rating,Isnull(Lag(Avg_Customer_Rating) Over (Order by Full_Date),0) as Prev_Avg_Cust_Rating from (
Select Full_Date,Avg(Customer_Rating) Avg_Customer_Rating from Fact_Orders A join Dim_Date B on
A.Date_ID=B.Date_ID
Group by Full_Date) 
as A) as B;

Q090. Using CTEs, build a multi-step summary joining fact_orders, fact_order_items, dim_menu_item, dim_restaurant, and dim_city to get city-level item volume, gross food value, and net order value.
With CTE as (Select City_ID,Sum(Quantity) Volume,Sum(Gross_Food_Amount) Gross_Value,
Sum(Net_Order_Amount) Net_Order_Value from Fact_Orders A join Dim_Restaurant B
on A.Restaurant_ID=B.Restaurant_ID Join Dim_Zone C on B.Zone_ID=C.Zone_ID
Join Fact_Order_Items D on A.Order_Id=D.Order_Id
Group by City_ID),
CTE1 as (Select City_Name,CTE.* from CTE join Dim_City on CTE.City_ID=Dim_City.City_ID)
Select * from CTE1
Order by 1;

================================================================================
TIER 4: ADVANCED LEVEL (QUESTIONS 91 - 120)
Focus: Data Quality Audits, Financial Reconciliation, Unit Economics, RFM/Cohort Analytics, and SQL Server (T-SQL) Production Patterns (MERGE, Views, Stored Procedures, Indexing)
================================================================================

Q091. Financial Formula Audit (fact_orders): Verify whether (gross_food_amount - discount_amount + delivery_fee + packaging_charge + gst_amount + rider_tip) equals net_order_amount across all 200 rows, and return any discrepancies where ABS(calc_net - net_order_amount) > 0.05.
Select *,ABS(Caluclated_Net-Net_Order_Amount) as 'ABS(Caluclated_Net-Net_Order_Amount)' from (
Select Order_Id,Order_Timestamp,([Gross_Food_Amount]-[Discount_Amount]+[Delivery_Fee]+[Packaging_Charge]+[GST_Amount]+[Rider_Tip]) as 'Caluclated_Net',
Net_Order_Amount from Fact_Orders) as A
Where ABS(Caluclated_Net-Net_Order_Amount) > 0.05;

Q092. Line-Item Math Audit (fact_order_items): Check every row in fact_order_items for item_total_amount != quantity * unit_price, or unit_price != dim_menu_item.base_price.
Select *,(Quantity * Unit_Price) 'Quantity * Unit_Price',Base_price from 
Fact_Order_Items A Join Dim_Menu_Item B on A.Menu_Item_Id=B.Menu_Item_Id
Where (Item_Total_Amount <> (Quantity * Unit_Price))
or (Unit_Price <> Base_price);

Q093.Compare fact_orders.gross_food_amount against aggregated SUM(fact_order_items.item_total_amount) per order_id using a FULL OUTER JOIN or check to amount mismatches.
With CTE1 as (
Select Order_ID,Sum(Item_Total_Amount) Agg_Item_Total_Amount from Fact_Order_Items
Group by Order_ID),
CTE2 as (Select Order_Id,Gross_Food_Amount from Fact_Orders)

Select CTE2.Order_ID,Gross_Food_Amount,Agg_Item_Total_Amount from CTE1 full join CTE2 on CTE1.Order_Id=CTE2.Order_Id
where Gross_Food_Amount <> Agg_Item_Total_Amount;


Q094. Referential Integrity & Orphan Check: Write a single or multi-part audit query checking for orphaned foreign keys in fact_orders (date_id, customer_id, restaurant_id, delivery_partner_id, payment_method_id) and fact_order_items (order_id, menu_item_id) against their parent dimension tables.
Select Distinct(A.Date_ID) as 'Orphaned Foreign Key (Date_ID)'from Fact_Orders A Left Join
Dim_Date B on A.Date_ID=B.Date_ID
Where B.Date_ID is Null;

Select Distinct(A.Customer_ID) as 'Orphaned Foreign Key (Customer_ID)' from Fact_Orders A Left Join
Dim_Customer B on A.Customer_ID=B.Customer_ID
Where B.Customer_ID is Null;

Select Distinct(A.Restaurant_ID) as 'Orphaned Foreign Key (Restaurant_ID)' from Fact_Orders A Left Join
Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Where B.Restaurant_ID is Null;

Select Distinct(A.Delivery_Partner_ID) as 'Orphaned Foreign Key (Delivery_Partner_ID)' from Fact_Orders A Left Join
Dim_Delivery_Partner B on A.Delivery_Partner_ID=B.Delivery_Partner_ID
Where B.Delivery_Partner_ID is Null;

Select Distinct(A.Payment_Method_ID) as 'Orphaned Foreign Key (Payment_Method_ID)' from Fact_Orders A Left Join
Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Where B.Payment_Method_ID is Null;

Select Distinct(A.Order_ID) as 'Orphaned Foreign Key (Order_ID)' from Fact_Order_Items A Left Join Fact_Orders B on A.Order_Id=B.Order_Id
Where B.Order_Id is Null;

Select Distinct(A.Menu_Item_Id) as 'Orphaned Foreign Key (Menu_Item_Id)' from Fact_Order_Items A Left Join 
Dim_Menu_Item B on A.Menu_Item_Id=B.Menu_Item_Id
Where B.Menu_Item_Id is Null;

Q095. Status-vs-Rating & Status-vs-Fee Anomaly Audit: Identify orders where order_status IN ('Cancelled', 'Returned') but customer_rating IS NOT NULL or rider_tip > 0, or where order_status = 'Delivered' and customer_rating IS NULL.
Select Order_Id,Order_Status,Customer_Rating,Rider_Tip,'Cancelled/Returned with Rating or Tip' AS Anomaly_Reason  from Fact_Orders Where Order_Status in ('Cancelled', 'Returned') and (Customer_Rating is Not Null or Rider_Tip > 0)
Union All
Select Order_Id,Order_Status,Customer_Rating,Rider_Tip,'Delivered with Missing Rating' AS Anomaly_Reason  from Fact_Orders Where Order_Status in ('Delivered') and Customer_Rating is Null;

Q096. Customer-Restaurant Zone Mismatch Analysis: Compare dim_customer.zone_id against dim_restaurant.zone_id (and city_id via dim_zone) for every order to identify cross-zone vs. same-zone orders and compare distance_km and total_delivery_mins between them.
With CTE1 as (
Select Zone_ID as [Dim_Customer_Zone_ID],Order_Id as Cust_Order_Id,Distance_KM as Cust_Distance_KM,Total_Delivery_Mins as Cust_Total_Delivery_Mins  from Fact_Orders A join Dim_Customer B
on A.Customer_id=B.Customer_id),
CTE2 as (
Select Zone_ID as [Dim_Restaurant_Zone_ID],Order_Id as Rest_Order_Id,Distance_KM as Rest_Distance_KM,Total_Delivery_Mins as Rest_Total_Delivery_Mins  from Fact_Orders A join Dim_Restaurant B
on A.Restaurant_ID=B.Restaurant_ID),
CTE3 as (
Select Cust_Order_Id as Order_ID,Dim_Customer_Zone_ID as Customer_Zone_ID,[Dim_Restaurant_Zone_ID] as Restaurant_Zone_ID,
Cust_Total_Delivery_Mins as Total_Delivery_Mins,Cust_Distance_KM as Distance_KM,Case When Dim_Customer_Zone_ID = Dim_Restaurant_Zone_ID then 'Same-Zone' else 'Cross-Zone' end as [Zone-Category] from CTE1 join CTE2
on CTE1.Cust_Order_Id=CTE2.Rest_Order_Id)
Select * from CTE3;


With CTE1 as (
Select Zone_ID as [Dim_Customer_Zone_ID],Order_Id as Cust_Order_Id,Distance_KM as Cust_Distance_KM,Total_Delivery_Mins as Cust_Total_Delivery_Mins  from Fact_Orders A join Dim_Customer B
on A.Customer_id=B.Customer_id),
CTE2 as (
Select Zone_ID as [Dim_Restaurant_Zone_ID],Order_Id as Rest_Order_Id,Distance_KM as Rest_Distance_KM,Total_Delivery_Mins as Rest_Total_Delivery_Mins  from Fact_Orders A join Dim_Restaurant B
on A.Restaurant_ID=B.Restaurant_ID),
CTE3 as (
Select Cust_Order_Id as Order_ID,Dim_Customer_Zone_ID as Customer_Zone_ID,[Dim_Restaurant_Zone_ID] as Restaurant_Zone_ID,
Cust_Total_Delivery_Mins as Total_Delivery_Mins,Cust_Distance_KM as Distance_KM,Case When Dim_Customer_Zone_ID = Dim_Restaurant_Zone_ID then 'Same-Zone' else 'Cross-Zone' end as [Zone-Category] from CTE1 join CTE2
on CTE1.Cust_Order_Id=CTE2.Rest_Order_Id)
Select [Zone-Category],Count(Order_ID) Number_Of_Orders,Sum(Total_Delivery_Mins) Total_Delivery_Mins,
Sum(Distance_KM) Distance_KM from CTE3
Group by [Zone-Category];

Q097.Count how many order rows have 'True' for all three veg flags (Is_Pure_Veg in Dim_Restaurant, Is_Veg_Friendly in Dim_Cuisine, and Is_Veg in Dim_Menu_Item) versus those that do not ('Matched Across All' vs. 'Non-Matched').
With CTE1 as (Select Order_ID,Is_Pure_Veg as Is_Pure_Veg_Rest from Dim_Restaurant A join Fact_Orders B on A.Restaurant_ID=B.Restaurant_ID),
CTE2 as (Select Order_Id,Is_Veg_Friendly as Is_Veg_Friendly_Cui from Dim_Cuisine A Join Dim_Restaurant B on A.Cuisine_ID=B.Cuisine_ID
Join Fact_Orders C on B.Restaurant_ID=C.Restaurant_ID),
CTE3 as (Select Order_Id,Is_Veg as Is_Veg_Menu_Item from Dim_Cuisine A Join Dim_Restaurant B on A.Cuisine_ID=B.Cuisine_ID
Join Fact_Orders C on B.Restaurant_ID=C.Restaurant_ID Join Dim_Menu_Item D on C.Restaurant_ID=D.Restaurant_ID)

Select Category,Count(*) Number_Of_Orders from (
Select CTE1.Order_ID,Is_Pure_Veg_Rest,Is_Veg_Friendly_Cui,Is_Veg_Menu_Item,Case When Is_Pure_Veg_Rest in ('True') and Is_Veg_Friendly_Cui in ('True') and Is_Veg_Menu_Item in ('True')
Then 'Matched Across All' Else 'Non-Matched' end as Category from CTE1 Join CTE2 on CTE1.Order_ID=CTE2.Order_ID
Join CTE3 on CTE2.Order_ID=CTE3.Order_ID) as A
Group by Category;


Q098. Platform & Restaurant Unit Economics Model: For 'Delivered' orders, estimate:
      - Restaurant commission (gross_food_amount * commission_pct / 100.0)
      - Payment gateway cost (net_order_amount * gateway_fee_pct / 100.0)
      - Delivery fleet allowance (distance_km * per_km_allowance_inr)
      - Net delivery fee spread (delivery_fee - distance_km * per_km_allowance_inr)
      - Implied contribution margin under explicit assumptions for discount/promo absorption.
--- Restaurant commission (gross_food_amount * commission_pct / 100.0)
Select Order_Status,Sum(Gross_Food_Amount) as Gross_Food_Amount ,Sum(Commission_Pct) as Commission_Pct,
Sum((Gross_Food_Amount*Commission_Pct)/100) as Restaurant_Commission From Fact_Orders A join
Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Where Order_Status in ('Delivered')
Group by Order_Status;

---Payment gateway cost (net_order_amount * gateway_fee_pct / 100.0)
Select Order_Status,Sum(Net_Order_Amount) Net_Order_Amount,Sum(Gateway_Fee_Pct) Gateway_Fee_Pct,
Sum((Net_Order_Amount * Gateway_Fee_Pct)/100) as Payment_Gateway_Cost
From Fact_Orders A join Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Where Order_Status in ('Delivered')
Group by Order_Status;

---Delivery fleet allowance (distance_km * per_km_allowance_inr)
Select Order_Status,Sum(Distance_KM) Distance_KM,Sum(Per_Km_Allowance_Inr) Per_Km_Allowance_Inr,
Sum((Distance_KM * Per_Km_Allowance_Inr)) as Delivery_Fleet_Allowance 
from Fact_Orders A join Dim_Delivery_Partner B 
on A.Delivery_Partner_ID=B.Delivery_Partner_ID Join Dim_Vehicle_Type C on B.Vehicle_Type_ID=C.Vehicle_Type_ID
Where Order_Status in ('Delivered')
Group by Order_Status;

---Net delivery fee spread (delivery_fee - distance_km * per_km_allowance_inr)
Select Order_Status,Sum(Delivery_Fee) Delivery_Fee,Sum(Distance_KM) Distance_KM,
Sum(Per_Km_Allowance_Inr) Per_Km_Allowance_Inr,
Sum(Delivery_Fee-(Distance_KM * Per_Km_Allowance_Inr))  as Net_delivery_fee_spread
from Fact_Orders A join Dim_Delivery_Partner B 
on A.Delivery_Partner_ID=B.Delivery_Partner_ID Join Dim_Vehicle_Type C on B.Vehicle_Type_ID=C.Vehicle_Type_ID
Where Order_Status in ('Delivered')
Group by Order_Status;

--- Implied contribution margin under explicit assumptions for discount/promo absorption.
Declare @Platform_Promo_Absorption_Rate Decimal(4,2)=0.50;

With CTE1 as (Select Order_Status,Sum(Gross_Food_Amount) as Gross_Food_Amount ,Sum(Commission_Pct) as Commission_Pct,
Sum((Gross_Food_Amount*Commission_Pct)/100) as Restaurant_Commission From Fact_Orders A join
Dim_Restaurant B on A.Restaurant_ID=B.Restaurant_ID
Where Order_Status in ('Delivered')
Group by Order_Status),
CTE2 as (Select Order_Status,Sum(Net_Order_Amount) Net_Order_Amount,Sum(Gateway_Fee_Pct) Gateway_Fee_Pct,
Sum((Net_Order_Amount * Gateway_Fee_Pct)/100) as Payment_Gateway_Cost
From Fact_Orders A join Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Where Order_Status in ('Delivered')
Group by Order_Status),
CTE3 as (Select Order_Status,Sum(Distance_KM) Distance_KM,Sum(Per_Km_Allowance_Inr) Per_Km_Allowance_Inr,
Sum((Distance_KM * Per_Km_Allowance_Inr)) as Delivery_Fleet_Allowance 
from Fact_Orders A join Dim_Delivery_Partner B 
on A.Delivery_Partner_ID=B.Delivery_Partner_ID Join Dim_Vehicle_Type C on B.Vehicle_Type_ID=C.Vehicle_Type_ID
Where Order_Status in ('Delivered')
Group by Order_Status),
CTE4 as (Select Order_Status,Sum(Delivery_Fee) Delivery_Fee,Sum(Distance_KM) Distance_KM,
Sum(Per_Km_Allowance_Inr) Per_Km_Allowance_Inr,
Sum(Delivery_Fee-(Distance_KM * Per_Km_Allowance_Inr))  as Net_delivery_fee_spread
from Fact_Orders A join Dim_Delivery_Partner B 
on A.Delivery_Partner_ID=B.Delivery_Partner_ID Join Dim_Vehicle_Type C on B.Vehicle_Type_ID=C.Vehicle_Type_ID
Where Order_Status in ('Delivered')
Group by Order_Status),
CTE5 as (
Select Order_Status,Sum(Discount_Amount) Discount_Amount
,Sum(@Platform_Promo_Absorption_Rate * Discount_Amount) as Order_Platform_Absorbed_Discount From Fact_Orders
Group by Order_Status)

Select CTE1.Order_Status,Restaurant_Commission,Payment_Gateway_Cost,
Delivery_Fleet_Allowance,Net_delivery_fee_spread,
(Restaurant_Commission+Net_delivery_fee_spread-Payment_Gateway_Cost-Order_Platform_Absorbed_Discount) as Implied_Contribution_Margin 
From CTE1 Join CTE2 on CTE1.Order_Status=CTE2.Order_Status
Join CTE3 on CTE2.Order_Status=CTE3.Order_Status
Join CTE4 on CTE3.Order_Status=CTE4.Order_Status
Join CTE5 on CTE4.Order_Status=CTE5.Order_Status;

Q099. Discount Efficiency & Burn Analysis: Calculate total discount_amount ("discount burn") per membership_id / tier_name and city_name, and compute incremental net_order_amount per rupee of discount given.
Select City_Name,C.Membership_ID,Tier_Name,Sum(Discount_Amount) as Discount_Burn,Sum(Net_Order_Amount) Net_Order_Amount,
Sum(Net_Order_Amount)/Sum(Discount_Amount) as Net_Order_Per_Rupee_Discount
from Fact_Orders A join Dim_Customer B on A.Customer_id=B.Customer_id Join Dim_Membership C on
B.Membership_ID=C.Membership_ID Join Dim_Restaurant D on A.Restaurant_ID=D.Restaurant_ID
Join Dim_Zone E on D.Zone_ID=E.Zone_ID
Join Dim_City F on E.City_Id=F.City_Id
WHERE A.Order_Status = 'Delivered' 
Group by City_Name,C.Membership_ID,Tier_Name
Having  Sum(Discount_Amount) <> 0 and Sum(Net_Order_Amount) <> 0
Order by 4;

Q100. Delivery Partner SLA & Speed Leaderboard: Build a composite performance score or multi-metric ranking for dim_delivery_partner combining delivered order count, average total_delivery_mins, average customer_rating, and partner_rating.
SELECT
    Delivery_Partner_ID,
    [Delivered_Order_Count],
    DENSE_RANK() OVER (ORDER BY [Delivered_Order_Count] DESC) AS DR_DOC,
    Avg_Total_Delivery_Mins,
    DENSE_RANK() OVER (ORDER BY Avg_Total_Delivery_Mins ASC) AS DR_ATDM,
    Avg_Customer_Rating,
    DENSE_RANK() OVER (ORDER BY Avg_Customer_Rating DESC) AS DR_ACR,
    Partner_Rating,
    DENSE_RANK() OVER (ORDER BY Partner_Rating DESC) AS DR_PR,
    Composite_Score,
    DENSE_RANK() OVER (ORDER BY Composite_Score DESC) AS DR_CS
FROM (
    SELECT
        *,
        CAST(
            (0.25 * (PERCENT_RANK() OVER (ORDER BY [Delivered_Order_Count] ASC) * 100.0))
            + (0.25 * ((1.0 - PERCENT_RANK() OVER (ORDER BY Avg_Total_Delivery_Mins ASC)) * 100.0))
            + (0.25 * (PERCENT_RANK() OVER (ORDER BY Avg_Customer_Rating ASC) * 100.0))
            + (0.25 * (PERCENT_RANK() OVER (ORDER BY Partner_Rating ASC) * 100.0))
            AS DECIMAL(6, 2)
        ) AS Composite_Score
    FROM (
        SELECT
            A.Delivery_Partner_ID,
            COUNT(Order_Id) AS [Delivered_Order_Count],
            AVG(CAST(Total_Delivery_Mins AS DECIMAL(10, 2))) AS Avg_Total_Delivery_Mins,
            AVG(CAST(Customer_Rating AS DECIMAL(10, 2))) AS Avg_Customer_Rating,
            AVG(CAST(Partner_Rating AS DECIMAL(10, 2))) AS Partner_Rating
        FROM Dim_Delivery_Partner A
        JOIN Fact_Orders B
            ON A.Delivery_Partner_ID = B.Delivery_Partner_ID
        WHERE Order_Status = 'Delivered'
        GROUP BY A.Delivery_Partner_ID
    ) AS A
) AS B
ORDER BY
    DR_CS ASC,
    Delivery_Partner_ID ASC;

Q101. Restaurant Churn / Low-Engagement Detection: Identify restaurants in dim_restaurant with high rating (>= 4.3) but low order volume or lower customer_rating in fact_orders for 'Delivered' Orders.;
SELECT
    *,
    DENSE_RANK() OVER (ORDER BY Restaurant_Rating) AS DR_LV_RR,
    DENSE_RANK() OVER (ORDER BY Customer_Rating) AS DR_LV_CR,
    CASE
        WHEN Volume < AVG(CAST(Volume AS DECIMAL(12, 2))) OVER ()
             AND Customer_Rating < AVG(CAST(Customer_Rating AS DECIMAL(10, 2))) OVER ()
            THEN 'Low Volume & Lower Customer Rating'
        WHEN Volume < AVG(CAST(Volume AS DECIMAL(12, 2))) OVER ()
            THEN 'Low Order Volume'
        WHEN Customer_Rating < AVG(CAST(Customer_Rating AS DECIMAL(10, 2))) OVER ()
            THEN 'Lower Customer Rating'
        ELSE 'Healthy Engagement'
    END AS Churn_Risk_Flag
FROM (
    SELECT
        A.Restaurant_ID,
        AVG(CAST(B.Rating AS DECIMAL(10, 2))) AS Restaurant_Rating,
        COUNT(A.Order_Id) AS Volume,
        AVG(CAST(A.Customer_Rating AS DECIMAL(10, 2))) AS Customer_Rating
    FROM Fact_Orders A
    JOIN Dim_Restaurant B
        ON A.Restaurant_ID = B.Restaurant_ID
    WHERE A.Order_Status = 'Delivered'
    GROUP BY
        A.Restaurant_ID
    HAVING
        AVG(CAST(B.Rating AS DECIMAL(10, 2))) >= 4.3
) AS A
ORDER BY
    Restaurant_ID ASC;

Q102. High-Value Customer RFM-Style Segmentation: Using fact_orders and dim_customer, calculate each customers Recency (days since last order relative to max date in dataset), Frequency (order count), and Monetary value (SUM(net_order_amount)), then assign customer segments using NTILE() or CASE.
With CTE1 as (Select Customer_ID,Max(Cast(Order_Timestamp as Date)) as Max_Order_Date from Fact_Orders
Group by Customer_ID)

Select *,NTILE(4) Over (Order by [Monetary Value] desc,Customer_ID) Bucket_On_Monetary from (
Select A.Customer_ID,Cast(Order_Timestamp as Date) as Order_Date,Count(*) as [Order Count],
Sum(Net_Order_Amount) as [Monetary Value] from Fact_Orders A join CTE1 on A.Customer_ID=CTE1.Customer_ID
And Cast(A.Order_Timestamp as Date)=CTE1.Max_Order_Date
Group by A.Customer_ID,Cast(Order_Timestamp as Date))as A;

/** Calculation of NTILE
For N rows split into n buckets:

Base rows per bucket: base_size = N / n (integer division)

Remainder rows: rem = N % n

Buckets 1 through rem each get base_size + 1 rows.

Buckets rem + 1 through n each get base_size rows.

With N = 6 and n = 4:

base_size = 6 / 4 = 1

rem = 6 % 4 = 2

Buckets 1 and 2 (first 2 buckets) each get 1 + 1 = 2 rows.

Buckets 3 and 4 (remaining buckets) each get 1 row.
**/

Q103. Cancellation & Return Root-Cause Profiling: Analyze 'Cancelled' and 'Returned' orders across city_name, cuisine_name, payment_category, and total_delivery_mins to spot patterns behind failed or returned orders.
With CTE1 as (Select City_Name,Cuisine_Name,Payment_Category,Sum(Total_Delivery_Mins) Total_Delivery_Mins,
Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins From
Fact_Orders A Join Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Join Dim_Restaurant C on A.Restaurant_ID=C.Restaurant_ID
Join Dim_Cuisine D on C.Cuisine_ID=D.Cuisine_ID
Join Dim_Zone E on C.Zone_ID=E.Zone_ID
Join Dim_City F on E.City_Id=F.City_Id
Where Order_Status in ('Cancelled')
Group by City_Name,Cuisine_Name,Payment_Category),

CTE2 as (Select City_Name,Cuisine_Name,Payment_Category,Sum(Total_Delivery_Mins) Total_Delivery_Mins,
Avg(Total_Delivery_Mins) Avg_Total_Delivery_Mins From
Fact_Orders A Join Dim_Payment_Method B on A.Payment_Method_ID=B.Payment_Method_ID
Join Dim_Restaurant C on A.Restaurant_ID=C.Restaurant_ID
Join Dim_Cuisine D on C.Cuisine_ID=D.Cuisine_ID
Join Dim_Zone E on C.Zone_ID=E.Zone_ID
Join Dim_City F on E.City_Id=F.City_Id
Where Order_Status in ('Returned')
Group by City_Name,Cuisine_Name,Payment_Category)

Select COALESCE(CTE1.City_Name, CTE2.City_Name) AS City_Name,COALESCE(CTE1.Cuisine_Name, CTE2.Cuisine_Name) AS Cuisine_Name,
COALESCE(CTE1.Payment_Category, CTE2.Payment_Category) AS Payment_Category,
ISNULL(CTE1.Total_Delivery_Mins,0) as Total_Delivery_Mins_Cancelled,
ISNull(CTE1.Avg_Total_Delivery_Mins,0) as Avg_Total_Delivery_Mins_Cancelled,
ISNULL(CTE2.Total_Delivery_Mins,0) as Total_Delivery_Mins_Returned,
ISNull(CTE2.Avg_Total_Delivery_Mins,0) as Avg_Total_Delivery_Mins_Returned from CTE1 full outer Join CTE2
on CTE1.City_Name=CTE2.City_Name and CTE1.Cuisine_Name=CTE2.Cuisine_Name and CTE1.Payment_Category=CTE2.Payment_Category

Q104. Peak-Hour Bottleneck Analysis: Identify the top 3 hours of the day by order volume and check whether prep_time_mins or total_delivery_mins spikes during those peak hours.
Select Order_Date,Hour,Order_Volume,[Top_Hr's/Date] as [Top_3Hr's/Date],Prep_Time_Mins,Total_Delivery_Mins,Avg_Prep_Time_Mins,Avg_Total_Delivery_Mins,Bottleneck_Status from (
Select *,
CASE
    WHEN Avg_Prep_Time_Mins > AVG(Avg_Prep_Time_Mins) OVER (Partition by Order_Date)
         AND Avg_Total_Delivery_Mins > AVG(Avg_Total_Delivery_Mins) OVER (Partition by Order_Date)
        THEN 'Both Prep & Delivery Spike'
    WHEN Avg_Prep_Time_Mins > AVG(Avg_Prep_Time_Mins) OVER (Partition by Order_Date)
        THEN 'Prep Time Spike'
    WHEN Avg_Total_Delivery_Mins > AVG(Avg_Total_Delivery_Mins) OVER (Partition by Order_Date)
        THEN 'Delivery Time Spike'
    ELSE 'No Per-Order Spike'
END AS Bottleneck_Status
from (
Select *,Row_Number () Over (Partition by Order_Date Order by Order_Volume Desc) [Top_Hr's/Date] from (
Select Cast(Order_Timestamp as Date) Order_Date,Datepart(hh,Order_Timestamp) Hour,Count(*) Order_Volume,Sum(Prep_Time_Mins) Prep_Time_Mins,Sum(Total_Delivery_Mins) Total_Delivery_Mins,
Avg(Cast(Prep_Time_Mins as Decimal(10, 2))) Avg_Prep_Time_Mins,Avg(Cast(Total_Delivery_Mins as Decimal(10, 2))) Avg_Total_Delivery_Mins
from Fact_Orders
Group by Cast(Order_Timestamp as Date),Datepart(hh,Order_Timestamp)) as A
) as B
Where [Top_Hr's/Date] <=3) as C
Order by 1,4;

Q105. Menu Item Attach Rate & Revenue Concentration: Calculate each menu items share of total fact_order_items revenue and orders, and identify items driving the top 80% of item revenue.
WITH CTE1 AS (
    SELECT
        C.Menu_Item_Id,
        C.Item_Name,
        B.Restaurant_ID,
        B.Restaurant_Name,
        A.Order_Id,
        CAST(
            CAST(A.Net_Order_Amount AS DECIMAL(14, 2))
            * (
                CAST(D.Quantity AS DECIMAL(12, 4))
                / NULLIF(SUM(CAST(D.Quantity AS DECIMAL(12, 4))) OVER (PARTITION BY A.Order_Id), 0)
            )
            AS DECIMAL(14, 2)
        ) AS Allocated_Item_Revenue
    FROM Fact_Orders A
    JOIN Fact_Order_Items D
        ON A.Order_Id = D.Order_Id
    JOIN Dim_Menu_Item C
        ON D.Menu_Item_Id = C.Menu_Item_Id
    JOIN Dim_Restaurant B
        ON C.Restaurant_ID = B.Restaurant_ID
    WHERE A.Order_Status = 'Delivered'
),
CTE2 AS (
    SELECT
        CAST(SUM(Allocated_Item_Revenue) * 0.80 AS DECIMAL(14, 2)) AS Target_80_Pct_Revenue
    FROM CTE1
)
SELECT
    Menu_Item_Id,
    Item_Name,
    Restaurant_ID,
    Restaurant_Name,
    Item_Revenue,
    Revenue_Share_Pct,
    Number_Of_Orders,
    Order_Share_Pct,
    DR,
    Cumulative_Revenue
FROM (
    SELECT
        *,
        CAST(
            SUM(Item_Revenue) OVER (
                ORDER BY DR, Menu_Item_Id
                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
            ) AS DECIMAL(14, 2)
        ) AS Cumulative_Revenue,
        CAST(
            ISNULL(
                SUM(Item_Revenue) OVER (
                    ORDER BY DR, Menu_Item_Id
                    ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
                ),
                0
            ) AS DECIMAL(14, 2)
        ) AS Prior_Cumulative_Revenue
    FROM (
        SELECT
            *,
            CAST(
                (Item_Revenue * 100.0) / NULLIF(SUM(Item_Revenue) OVER (), 0)
                AS DECIMAL(10, 2)
            ) AS Revenue_Share_Pct,
            CAST(
                (Number_Of_Orders * 100.0) / NULLIF(SUM(Number_Of_Orders) OVER (), 0)
                AS DECIMAL(10, 2)
            ) AS Order_Share_Pct,
            DENSE_RANK() OVER (ORDER BY Item_Revenue DESC, Menu_Item_Id ASC) AS DR
        FROM (
            SELECT
                Menu_Item_Id,
                Item_Name,
                Restaurant_ID,
                Restaurant_Name,
                CAST(SUM(Allocated_Item_Revenue) AS DECIMAL(14, 2)) AS Item_Revenue,
                COUNT(DISTINCT Order_Id) AS Number_Of_Orders
            FROM CTE1
            GROUP BY
                Menu_Item_Id,
                Item_Name,
                Restaurant_ID,
                Restaurant_Name
        ) AS A
    ) AS B
) AS C
WHERE Prior_Cumulative_Revenue < (SELECT Target_80_Pct_Revenue FROM CTE2)
ORDER BY
    DR ASC,
    Menu_Item_Id ASC;

Q106. Create View based on Delivered Fact Orders.
Create View Delivered_Fact_Orders_VW as (
Select * from Fact_Orders where Order_Status='Delivered');

Q106. Create Aggregated view based on Date_ID & Customer_ID By using Delivered Orders
Create View Agg_Fact_Orders_VW as (
Select Date_ID,Customer_ID,Sum(Distance_KM) as Distance_KM,Sum(Prep_Time_Mins) as Prep_Time_Mins,
Sum(Total_Delivery_Mins) as Total_Delivery_Mins,Sum(Gross_Food_Amount) as Gross_Food_Amount,
Sum(Delivery_Fee) as Delivery_Fee,Sum(Packaging_Charge) as Packaging_Charge,
Sum(Discount_Amount) as Discount_Amount,Sum(GST_Amount) as GST_Amount,
Sum(Rider_Tip) as Rider_Tip,Sum(Net_Order_Amount) as Net_Order_Amount,
Avg(Customer_Rating) as Customer_Rating from Fact_Orders
Where Order_Status='Delivered'
Group by Date_ID,Customer_ID); 

Select * from Agg_Fact_Orders_VW-----20261102	1

Q107. Show the Records Regarding to Particular Date_ID & Customer_ID

Method-1:
Create Proc SP_Agg_Fact_Orders_VW_DID_CID (
@Date_ID Varchar(10),
@Customer_ID Varchar(10),
@DID Varchar(10) Out,
@CID Varchar(10) Out,
@GFA decimal(38,2) Out,
@NOA Decimal(38,2) Out)
as
Begin
Select @DID=Date_ID,@CID=Customer_ID,@GFA=Gross_Food_Amount,@NOA=Net_Order_Amount from Agg_Fact_Orders_VW
where Date_ID=@Date_ID and Customer_ID = @Customer_ID
End;

Declare @DID Varchar(10),@CID Varchar(10),@GFA decimal(38,2),@NOA Decimal(38,2);
Exec SP_Agg_Fact_Orders_VW_DID_CID 
@Date_ID=20261102,
@Customer_ID=1,
@DID=@DID Out,
@CID=@CID Out,
@GFA=@GFA Out,
@NOA=@NOA Out;

Select @DID as Date_ID,
@CID as Customer_ID,
@GFA as Gross_Food_Amount,
@NOA as Net_Order_Amount

Method-2:
Alter Proc SP_Agg_Fact_Orders_VW_DID_CID_2 (@Date_ID Varchar(10),
@Customer_ID Varchar(10))
as Begin
Select * from Agg_Fact_Orders_VW
Where Date_ID = @Date_ID and Customer_ID = @Customer_ID
End;

Exec SP_Agg_Fact_Orders_VW_DID_CID_2 20261102,3

Q108. Create Index on Date_ID of Agg_Fact_Orders_SCHEMABINDING_VW
CREATE OR ALTER VIEW dbo.Agg_Fact_Orders_SCHEMABINDING_VW
WITH SCHEMABINDING
AS
SELECT
    Date_ID,
    Customer_ID,
    SUM(ISNULL(Distance_KM, 0))          AS Distance_KM,
    SUM(ISNULL(Prep_Time_Mins, 0))       AS Prep_Time_Mins,
    SUM(ISNULL(Total_Delivery_Mins, 0))  AS Total_Delivery_Mins,
    SUM(ISNULL(Gross_Food_Amount, 0))    AS Gross_Food_Amount,
    SUM(ISNULL(Delivery_Fee, 0))         AS Delivery_Fee,
    SUM(ISNULL(Packaging_Charge, 0))     AS Packaging_Charge,
    SUM(ISNULL(Discount_Amount, 0))      AS Discount_Amount,
    SUM(ISNULL(GST_Amount, 0))           AS GST_Amount,
    SUM(ISNULL(Rider_Tip, 0))            AS Rider_Tip,
    SUM(ISNULL(Net_Order_Amount, 0))     AS Net_Order_Amount,
    COUNT_BIG(*)                         AS Delivered_Order_Count
FROM dbo.Fact_Orders
WHERE Order_Status = 'Delivered'
GROUP BY
    Date_ID,
    Customer_ID;
GO

CREATE UNIQUE CLUSTERED INDEX Date_ID_Customer_ID_Index
ON dbo.Agg_Fact_Orders_SCHEMABINDING_VW (Date_ID, Customer_ID);
GO


Q109. Create Proc [Swiggy – Company & Data Overview] as Begin
Print('What Swiggy Is: Founded in 2014 and headquartered in Bengaluru, India, Swiggy is a leading on-demand convenience and food-delivery platform connecting millions of customers with restaurant partners and delivery executives across hundreds of Indian cities.

Core Business Verticals:

Swiggy Food: Online restaurant discovery, ordering, and hyperlocal food delivery.

Swiggy Instamart: Quick-commerce grocery and daily essentials delivery within minutes.

Swiggy Dineout & Genie: Restaurant table reservations/dining deals and hyperlocal parcel pick-up/drop services.

Key Data Entities in a Swiggy Database (Swiggy_Staging):

Dimensions: Customers, Restaurants, Menu Items, Cuisines, Categories, Cities, Zones, Delivery Partners, Vehicle Types, Payment Methods, Memberships, and Dates.

Facts: Order Headers (Fact_Orders) and Line-Item Details (Fact_Order_Items), tracking order statuses, pricing, timestamps, and delivery performance.

Role of Stored Procedures in Swiggys Data Pipeline: Stored procedures automate ETL workflows—validating raw staging records, removing duplicates, loading cleaned data into Dimension and Fact tables, updating order statuses, and generating daily city-wise KPI reports')
End

Exec [Swiggy – Company & Data Overview]

================================================================================
END OF DOCUMENT
================================================================================

