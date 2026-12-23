Create Database Swiggy

Use Swiggy

Create Table Dim_Date (
Date_ID varchar(10) primary key,
Full_Date date,
Day_Of_Week varchar(10),
Is_Weekend Varchar(10),
Month Varchar(5),
Quarter Varchar(5),
Year Varchar(5),
Is_Festival_Or_Event Varchar(5))

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Payment_Method (
Payment_Method_ID Varchar(10) Primary Key,
Method_Name Varchar(30),
Payment_Category Varchar(30),
Provider_Type Varchar(30),
Gateway_Fee_Pct decimal(10,2))


------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Membership (
Membership_ID Varchar(20) Primary Key,
Tier_Name Varchar(40),
Subscription_Fee decimal(10,2),
Extra_Discount_Pct decimal(10,2),
Free_Delivery_Limit decimal(10,2))


 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_Vehicle_Type (
 Vehicle_Type_ID Varchar(15) Primary Key,
 Model_Name Varchar(40),
 Fuel_Category Varchar(20),
 Max_Speed_Kmph Varchar(20),
 Per_Km_Allowance_Inr decimal(4,2))

 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_Cuisine (
 Cuisine_ID Varchar(10) Primary Key,
 Cuisine_Name Varchar(40),
 Is_Veg_Friendly Varchar(10),
 Avg_Prep_Time_Mins int)


 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_Category (
 Category_ID Varchar(10) Primary Key,
 Category_Name Varchar(40),
 Meal_Slot_Preference Varchar(15))

 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_City (
 City_Id Varchar(10) Primary Key,
 City_Name Varchar(40),
 State Varchar(15),
 Region Varchar(15))

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Zone (
Zone_ID Varchar(10) Primary Key,
Zone_Name Varchar(40),
City_ID Varchar(10) foreign key references Dim_City(City_ID),
Pincode Varchar(10),
Is_High_Demand_Zone Varchar(5))

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Restaurant (
Restaurant_ID Varchar(10) Primary Key,
Restaurant_Name Varchar(45),
Zone_ID Varchar(10) Foreign Key references Dim_Zone(Zone_ID),
Cuisine_ID Varchar(10) Foreign Key references Dim_Cuisine(Cuisine_ID),
Rating Decimal(8,2),
Cost_For_Two int,
Is_Pure_Veg Varchar(5),
Commission_Pct decimal(8,2))


------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Menu_Item (
Menu_Item_Id Varchar(10) Primary Key,
Item_Name Varchar(40),
Restaurant_ID Varchar(10) Foreign Key References Dim_Restaurant(Restaurant_ID),
Category_ID Varchar(10) Foreign Key References Dim_Category(Category_ID),
Is_Veg Varchar(5),
Base_price Int)


------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Customer (
Customer_id varchar(10) primary key,
Customer_Name Varchar(40) ,
Email Varchar(40),
Phone Varchar(15),
Zone_Id varchar(10) Foreign Key references Dim_Zone(Zone_ID),
Membership_ID Varchar(20) Foreign Key references Dim_Membership(Membership_ID),
Signup_Date Date)

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Delivery_Partner (
Delivery_Partner_ID Varchar(10) Primary Key,
Partner_Name Varchar(40),
Zone_Id varchar(10) Foreign Key references Dim_Zone(Zone_ID),
Vehicle_Type_ID Varchar(15)  Foreign Key references Dim_Vehicle_Type(Vehicle_Type_ID),
Partner_Rating Decimal(5,2),
Joining_Date Date,
Is_Active Varchar(5))


------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Fact_Orders (
Order_Id Varchar(10) Primary Key,
Date_ID varchar(10) Foreign Key references 	Dim_Date(Date_ID),
Order_Timestamp	Datetime,
Customer_ID varchar(10) Foreign Key references Dim_Customer(Customer_ID),
Restaurant_ID Varchar(10) Foreign Key references Dim_Restaurant(Restaurant_ID),
Delivery_Partner_ID Varchar(10) Foreign Key references 	Dim_Delivery_Partner(Delivery_Partner_ID),
Payment_Method_ID Varchar(10) Foreign Key references Dim_Payment_Method(Payment_Method_ID),
Order_Status Varchar(20),
Distance_KM decimal(8,2),	
Prep_Time_Mins int,
Total_Delivery_Mins int,
Gross_Food_Amount decimal(8,2),
Delivery_Fee decimal(8,2),
Packaging_Charge decimal(8,2),
Discount_Amount decimal(8,2),
GST_Amount decimal(8,2),
Rider_Tip decimal(8,2),
Net_Order_Amount decimal(8,2),
Customer_Rating decimal(2,1))

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Fact_Order_Items (
Order_Item_ID Varchar(10) Primary Key,
Order_ID Varchar(10) Foreign Key references Fact_Orders(Order_ID),
Menu_Item_Id Varchar(10) Foreign Key references Dim_Menu_Item(Menu_Item_Id),
Quantity int,
Unit_Price decimal(8,2),
Item_Total_Amount decimal(8,2),
Customization_Note Varchar(40))


------------------------------------------------------------------------------------------------------------------------------------------------------------------
Select Count(*) as Dim_Date from Dim_Date
Select Count(*) as Dim_Payment_Method from Dim_Payment_Method
Select Count(*) as Dim_Membership from Dim_Membership
Select Count(*) as Dim_Vehicle_Type from Dim_Vehicle_Type
Select Count(*) as Dim_Cuisine from Dim_Cuisine
Select Count(*) as Dim_Category from Dim_Category
Select Count(*) as Dim_City from Dim_City
Select Count(*) as Dim_Zone from Dim_Zone
Select Count(*) as Dim_Restaurant from Dim_Restaurant
Select Count(*) as Dim_Menu_Item from Dim_Menu_Item
Select Count(*) as Dim_Customer from Dim_Customer
Select Count(*) as Dim_Delivery_Partner from Dim_Delivery_Partner
Select Count(*) as Fact_Orders from Fact_Orders
Select Count(*) as Fact_Order_Items from Fact_Order_Items

------------------------------------------------------------------------------------------------------------------------------------------------------------------
Create Proc Prod_Records as Begin
SELECT
    (SELECT COUNT(*) FROM Dim_Date)            AS Dim_Date,
    (SELECT COUNT(*) FROM Dim_Payment_Method)  AS Dim_Payment_Method,
    (SELECT COUNT(*) FROM Dim_Membership)      AS Dim_Membership,
    (SELECT COUNT(*) FROM Dim_Vehicle_Type)    AS Dim_Vehicle_Type,
    (SELECT COUNT(*) FROM Dim_Cuisine)         AS Dim_Cuisine,
    (SELECT COUNT(*) FROM Dim_Category)        AS Dim_Category,
    (SELECT COUNT(*) FROM Dim_City)            AS Dim_City,
    (SELECT COUNT(*) FROM Dim_Zone)            AS Dim_Zone,
    (SELECT COUNT(*) FROM Dim_Restaurant)      AS Dim_Restaurant,
    (SELECT COUNT(*) FROM Dim_Menu_Item)       AS Dim_Menu_Item,
    (SELECT COUNT(*) FROM Dim_Customer)        AS Dim_Customer,
    (SELECT COUNT(*) FROM Dim_Delivery_Partner) AS Dim_Delivery_Partner,
    (SELECT COUNT(*) FROM Fact_Orders)         AS Fact_Orders,
    (SELECT COUNT(*) FROM Fact_Order_Items)    AS Fact_Order_Items;
	End

	Exec Prod_Records

	
	------------------------------------------------------------------------------------------------------------------------------------------------------------------








 






