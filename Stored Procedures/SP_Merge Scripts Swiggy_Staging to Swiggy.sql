
Create or Alter Proc Merge_Dim_Category_Stg_To_Dim_Category as
Begin

Merge into [Swiggy].[dbo].[Dim_Category] as Target Using [Swiggy_Staging].[dbo].[Dim_Category_Stg] as Source
on Target.Category_ID=Source.Category_ID

When matched then
Update Set

Target.Category_ID= Source.Category_ID,
Target.Category_Name=Source.Category_Name,
Target.Meal_Slot_Preference=Source.Meal_Slot_Preference

When not matched by target then

Insert (Category_ID,
Category_Name,
Meal_Slot_Preference) Values (Source.Category_ID,
Source.Category_Name,
Source.Meal_Slot_Preference);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc Merge_Dim_City_Stg_To_Dim_City as
Begin

Merge into [Swiggy].[dbo].[Dim_City] as Target Using [Swiggy_Staging].[dbo].[Dim_City_Stg] as Source
on Target.City_Id=Source.City_Id

When Matched Then
Update Set
Target.City_Id=Source.City_Id,
Target.City_Name=Source.City_Name,
Target.State=Source.State,
Target.Region=Source.Region

When not matched by target then
insert (City_Id,
City_Name,
State,
Region) Values (Source.City_Id,
Source.City_Name,
Source.State,
Source.Region);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc Merge_Dim_Cuisine_Stg_To_Dim_Cuisine as
Begin
Merge into  [Swiggy].[dbo].[Dim_Cuisine] as Target Using [Swiggy_Staging].[dbo].[Dim_Cuisine_Stg] as Source
On Target.Cuisine_ID=Source.Cuisine_ID

When Matched Then
Update Set
Target.Cuisine_ID=Source.Cuisine_ID,
Target.Cuisine_Name=Source.Cuisine_Name,
Target.Is_Veg_Friendly=Source.Is_Veg_Friendly,
Target.Avg_Prep_Time_Mins=Source.Avg_Prep_Time_Mins

When not matched by target
Then
Insert 
(Cuisine_ID,
Cuisine_Name,
Is_Veg_Friendly,
Avg_Prep_Time_Mins) Values (Source.Cuisine_ID,
Source.Cuisine_Name,
Source.Is_Veg_Friendly,
Source.Avg_Prep_Time_Mins);
End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Customer_Stg_To_Dim_Customer as 
Begin
Merge into  [Swiggy].[dbo].[Dim_Customer] as Target Using [Swiggy_Staging].[dbo].[Dim_Customer_Stg] as Source
On Target.Customer_id=Source.Customer_id

When Matched  Then
Update Set
Target.Customer_id=Source.Customer_id,
Target.Customer_Name=Source.Customer_Name,
Target.Email=Source.Email,
Target.Phone=Source.Phone,
Target.Zone_Id=Source.Zone_Id,
Target.Membership_ID=Source.Membership_ID,
Target.Signup_Date=Source.Signup_Date

When not matched by target then
Insert 
(Customer_id,
Customer_Name,
Email,
Phone,
Zone_Id,
Membership_ID,
Signup_Date) Values (Source.Customer_id,
Source.Customer_Name,
Source.Email,
Source.Phone,
Source.Zone_Id,
Source.Membership_ID,
Source.Signup_Date);
End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Date_Stg_To_Dim_Date as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Date] as Target Using [Swiggy_Staging].[dbo].[Dim_Date_Stg] as Source
On Target.Date_ID=Source.Date_ID

When Matched Then
Update Set
Target.Date_ID=Source.Date_ID,
Target.Full_Date=Source.Full_Date,
Target.Day_Of_Week=Source.Day_Of_Week,
Target.Is_Weekend=Source.Is_Weekend,
Target.Month=Source.Month,
Target.Quarter=Source.Quarter,
Target.Year=Source.Year,
Target.Is_Festival_Or_Event=Source.Is_Festival_Or_Event

When not matched by target then 
Insert (Date_ID,
Full_Date,
Day_Of_Week,
Is_Weekend,
Month,
Quarter,
Year,
Is_Festival_Or_Event) Values (Source.Date_ID,
Source.Full_Date,
Source.Day_Of_Week,
Source.Is_Weekend,
Source.Month,
Source.Quarter,
Source.Year,
Source.Is_Festival_Or_Event);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Delivery_Partner_Stg_To_Dim_Delivery_Partner as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Delivery_Partner] as Target Using [Swiggy_Staging].[dbo].[Dim_Delivery_Partner_Stg] as Source
On Target.Delivery_Partner_ID=Source.Delivery_Partner_ID

When matched then 
Update Set
Target.Delivery_Partner_ID=Source.Delivery_Partner_ID,
Target.Partner_Name=Source.Partner_Name,
Target.Zone_Id=Source.Zone_Id,
Target.Vehicle_Type_ID=Source.Vehicle_Type_ID,
Target.Partner_Rating=Source.Partner_Rating,
Target.Joining_Date=Source.Joining_Date,
Target.Is_Active=Source.Is_Active

When not matched by target then
Insert (Delivery_Partner_ID,
Partner_Name,
Zone_Id,
Vehicle_Type_ID,
Partner_Rating,
Joining_Date,
Is_Active) Values (Source.Delivery_Partner_ID,
Source.Partner_Name,
Source.Zone_Id,
Source.Vehicle_Type_ID,
Source.Partner_Rating,
Source.Joining_Date,
Source.Is_Active);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------


Create or Alter Proc  Merge_Dim_Membership_Stg_To_Dim_Membership as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Membership] as Target Using [Swiggy_Staging].[dbo].[Dim_Membership_Stg] as Source
On Target.Membership_ID=Source.Membership_ID

When Matched Then 
Update Set
Target.Membership_ID=Source.Membership_ID,
Target.Tier_Name=Source.Tier_Name,
Target.Subscription_Fee=Source.Subscription_Fee,
Target.Extra_Discount_Pct=Source.Extra_Discount_Pct,
Target.Free_Delivery_Limit=Source.Free_Delivery_Limit

When not matched by target then
Insert (Membership_ID,
Tier_Name,
Subscription_Fee,
Extra_Discount_Pct,
Free_Delivery_Limit) Values (Source.Membership_ID,
Source.Tier_Name,
Source.Subscription_Fee,
Source.Extra_Discount_Pct,
Source.Free_Delivery_Limit);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Menu_Item_Stg_To_Dim_Menu_Item as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Menu_Item] as Target Using [Swiggy_Staging].[dbo].[Dim_Menu_Item_Stg] as Source
On Target.Menu_Item_Id=Source.Menu_Item_Id

When Matched Then
Update Set
Target.Menu_Item_Id=Source.Menu_Item_Id,
Target.Item_Name=Source.Item_Name,
Target.Restaurant_ID=Source.Restaurant_ID,
Target.Category_ID=Source.Category_ID,
Target.Is_Veg=Source.Is_Veg,
Target.Base_price=Source.Base_price

When not matched by target then
Insert (Menu_Item_Id,
Item_Name,
Restaurant_ID,
Category_ID,
Is_Veg,
Base_price) Values (Source.Menu_Item_Id,
Source.Item_Name,
Source.Restaurant_ID,
Source.Category_ID,
Source.Is_Veg,
Source.Base_price);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Payment_Method_Stg_To_Dim_Payment_Method as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Payment_Method] as Target Using [Swiggy_Staging].[dbo].[Dim_Payment_Method_Stg] as Source
On Target.Payment_Method_ID=Source.Payment_Method_ID

When matched Then
Update Set
Target.Payment_Method_ID=Source.Payment_Method_ID,
Target.Method_Name=Source.Method_Name,
Target.Payment_Category=Source.Payment_Category,
Target.Provider_Type=Source.Provider_Type,
Target.Gateway_Fee_Pct=Source.Gateway_Fee_Pct

When not matched by target then
Insert (Payment_Method_ID,
Method_Name,
Payment_Category,
Provider_Type,
Gateway_Fee_Pct) Values (Source.Payment_Method_ID,
Source.Method_Name,
Source.Payment_Category,
Source.Provider_Type,
Source.Gateway_Fee_Pct);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Restaurant_Stg_To_Dim_Restaurant as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Restaurant] as Target Using [Swiggy_Staging].[dbo].[Dim_Restaurant_Stg] as Source
On Target.Restaurant_ID=Source.Restaurant_ID

When Matched Then
Update Set
Target.Restaurant_ID=Source.Restaurant_ID,
Target.Restaurant_Name=Source.Restaurant_Name,
Target.Zone_ID=Source.Zone_ID,
Target.Cuisine_ID=Source.Cuisine_ID,
Target.Rating=Source.Rating,
Target.Cost_For_Two=Source.Cost_For_Two,
Target.Is_Pure_Veg=Source.Is_Pure_Veg,
Target.Commission_Pct=Source.Commission_Pct

When not matched by target then
Insert (Restaurant_ID,
Restaurant_Name,
Zone_ID,
Cuisine_ID,
Rating,
Cost_For_Two,
Is_Pure_Veg,
Commission_Pct) Values (Source.Restaurant_ID,
Source.Restaurant_Name,
Source.Zone_ID,
Source.Cuisine_ID,
Source.Rating,
Source.Cost_For_Two,
Source.Is_Pure_Veg,
Source.Commission_Pct);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------


Create or Alter Proc  Merge_Dim_Vehicle_Type_Stg_To_Dim_Vehicle_Type as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Vehicle_Type] as Target Using [Swiggy_Staging].[dbo].[Dim_Vehicle_Type_Stg] as Source
On Target.Vehicle_Type_ID=Source.Vehicle_Type_ID

When Matched Then
Update Set
Target.Vehicle_Type_ID=Source.Vehicle_Type_ID,
Target.Model_Name=Source.Model_Name,
Target.Fuel_Category=Source.Fuel_Category,
Target.Max_Speed_Kmph=Source.Max_Speed_Kmph,
Target.Per_Km_Allowance_Inr=Source.Per_Km_Allowance_Inr

When not matched by target then
Insert 
(Vehicle_Type_ID,
Model_Name,
Fuel_Category,
Max_Speed_Kmph,
Per_Km_Allowance_Inr) Values (Source.Vehicle_Type_ID,
Source.Model_Name,
Source.Fuel_Category,
Source.Max_Speed_Kmph,
Source.Per_Km_Allowance_Inr);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Dim_Zone_Stg_To_Dim_Zone as 
Begin

Merge into  [Swiggy].[dbo].[Dim_Zone] as Target Using [Swiggy_Staging].[dbo].[Dim_Zone_Stg] as Source
on Target.Zone_ID=Source.Zone_ID

When Matched Then
Update Set
Target.Zone_ID=Source.Zone_ID,
Target.Zone_Name=Source.Zone_Name,
Target.City_ID=Source.City_ID,
Target.Pincode=Source.Pincode,
Target.Is_High_Demand_Zone=Source.Is_High_Demand_Zone

When not matched by target then
Insert (Zone_ID,
Zone_Name,
City_ID,
Pincode,
Is_High_Demand_Zone) Values (Source.Zone_ID,
Source.Zone_Name,
Source.City_ID,
Source.Pincode,
Source.Is_High_Demand_Zone);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

Create or Alter Proc  Merge_Fact_Order_Items_Stg_To_Fact_Order_Items as 
Begin

Merge into  [Swiggy].[dbo].[Fact_Order_Items] as Target Using [Swiggy_Staging].[dbo].[Fact_Order_Items_Stg] as Source
on Target.Order_Item_ID=Source.Order_Item_ID

When Matched Then
Update Set
Target.Order_Item_ID=Source.Order_Item_ID,
Target.Order_ID=Source.Order_ID,
Target.Menu_Item_Id=Source.Menu_Item_Id,
Target.Quantity=Source.Quantity,
Target.Unit_Price=Source.Unit_Price,
Target.Item_Total_Amount=Source.Item_Total_Amount,
Target.Customization_Note=Source.Customization_Note

When Not Matched by Target Then
Insert (Order_Item_ID,
Order_ID,
Menu_Item_Id,
Quantity,
Unit_Price,
Item_Total_Amount,
Customization_Note) Values (Source.Order_Item_ID,
Source.Order_ID,
Source.Menu_Item_Id,
Source.Quantity,
Source.Unit_Price,
Source.Item_Total_Amount,
Source.Customization_Note);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------


Create or Alter Proc  Merge_Fact_Orders_Stg_To_Fact_Orders as 
Begin

Merge into  [Swiggy].[dbo].[Fact_Orders] as Target Using [Swiggy_Staging].[dbo].[Fact_Orders_Stg] as Source
On Target.Order_Id=Source.Order_Id

When Matched Then 
Update Set
Target.Order_Id=Source.Order_Id,
Target.Date_ID=Source.Date_ID,
Target.Order_Timestamp=Source.Order_Timestamp,
Target.Customer_ID=Source.Customer_ID,
Target.Restaurant_ID=Source.Restaurant_ID,
Target.Delivery_Partner_ID=Source.Delivery_Partner_ID,
Target.Payment_Method_ID=Source.Payment_Method_ID,
Target.Order_Status=Source.Order_Status,
Target.Distance_KM=Source.Distance_KM,
Target.Prep_Time_Mins=Source.Prep_Time_Mins,
Target.Total_Delivery_Mins=Source.Total_Delivery_Mins,
Target.Gross_Food_Amount=Source.Gross_Food_Amount,
Target.Delivery_Fee=Source.Delivery_Fee,
Target.Packaging_Charge=Source.Packaging_Charge,
Target.Discount_Amount=Source.Discount_Amount,
Target.GST_Amount=Source.GST_Amount,
Target.Rider_Tip=Source.Rider_Tip,
Target.Net_Order_Amount=Source.Net_Order_Amount,
Target.Customer_Rating=Source.Customer_Rating

When not matched by target then
Insert (Order_Id,
Date_ID,
Order_Timestamp,
Customer_ID,
Restaurant_ID,
Delivery_Partner_ID,
Payment_Method_ID,
Order_Status,
Distance_KM,
Prep_Time_Mins,
Total_Delivery_Mins,
Gross_Food_Amount,
Delivery_Fee,
Packaging_Charge,
Discount_Amount,
GST_Amount,
Rider_Tip,
Net_Order_Amount,
Customer_Rating) Values (Source.Order_Id,
Source.Date_ID,
Source.Order_Timestamp,
Source.Customer_ID,
Source.Restaurant_ID,
Source.Delivery_Partner_ID,
Source.Payment_Method_ID,
Source.Order_Status,
Source.Distance_KM,
Source.Prep_Time_Mins,
Source.Total_Delivery_Mins,
Source.Gross_Food_Amount,
Source.Delivery_Fee,
Source.Packaging_Charge,
Source.Discount_Amount,
Source.GST_Amount,
Source.Rider_Tip,
Source.Net_Order_Amount,
Source.Customer_Rating);

End

----------------------------------------------------------------------------------------------------------------------------------------------------------------

/***************
Create Proc MergingStg_Prod as 
Begin
Exec Merge_Dim_Category_Stg_To_Dim_Category;
Exec Merge_Dim_City_Stg_To_Dim_City;
Exec Merge_Dim_Cuisine_Stg_To_Dim_Cuisine;
Exec Merge_Dim_Date_Stg_To_Dim_Date;
Exec Merge_Dim_Payment_Method_Stg_To_Dim_Payment_Method;
Exec Merge_Dim_Vehicle_Type_Stg_To_Dim_Vehicle_Type;
Exec Merge_Dim_Membership_Stg_To_Dim_Membership;
Exec Merge_Dim_Zone_Stg_To_Dim_Zone;
Exec Merge_Dim_Customer_Stg_To_Dim_Customer;
Exec Merge_Dim_Delivery_Partner_Stg_To_Dim_Delivery_Partner;
Exec Merge_Dim_Restaurant_Stg_To_Dim_Restaurant;
Exec Merge_Dim_Menu_Item_Stg_To_Dim_Menu_Item;
Exec Merge_Fact_Orders_Stg_To_Fact_Orders;
Exec Merge_Fact_Order_Items_Stg_To_Fact_Order_Items;
End
*******************/

Exec MergingStg_Prod