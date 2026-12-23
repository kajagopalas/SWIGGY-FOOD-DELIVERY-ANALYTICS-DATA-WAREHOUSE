Create Database Swiggy_Staging

Use Swiggy_Staging

Create Table Dim_Date_Stg (
Date_ID varchar(10) primary key,
Full_Date date,
Day_Of_Week varchar(10),
Is_Weekend Varchar(10),
Month Varchar(5),
Quarter Varchar(5),
Year Varchar(5),
Is_Festival_Or_Event Varchar(5))

/**************
BULK INSERT dbo.Dim_Date_Stg
FROM 'C:\Users\Admin\Downloads\dim_date.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);
***************/

--------------------------------------------------------------------------------------------------------------------------------------------------------------
/**************
BULK INSERT dbo.Dim_Date_Stg
FROM 'C:\Users\Admin\Downloads\dim_date.csv'
WITH (
    FIRSTROW = 2,              -- Skips the header row (Row 1)
    FIELDTERMINATOR = ',',     -- Comma delimiter
    ROWTERMINATOR = '\n',      -- New line at the end of each row
    TABLOCK
)
***************/
------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Payment_Method_Stg (
Payment_Method_ID Varchar(10) Primary Key,
Method_Name Varchar(30),
Payment_Category Varchar(30),
Provider_Type Varchar(30),
Gateway_Fee_Pct decimal(10,2))

/**************
BULK INSERT dbo.Dim_Payment_Method_Stg
FROM 'C:\Users\Admin\Downloads\dim_payment_method.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);
***************/

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Membership_Stg (
Membership_ID Varchar(20) Primary Key,
Tier_Name Varchar(40),
Subscription_Fee decimal(10,2),
Extra_Discount_Pct decimal(10,2),
Free_Delivery_Limit decimal(10,2))

/**************
BULK INSERT dbo.Dim_Membership_Stg
FROM 'C:\Users\Admin\Downloads\dim_membership.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);
***************/

 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_Vehicle_Type_Stg (
 Vehicle_Type_ID Varchar(15) Primary Key,
 Model_Name Varchar(40),
 Fuel_Category Varchar(20),
 Max_Speed_Kmph Varchar(20),
 Per_Km_Allowance_Inr Varchar(20))


 /**************
BULK INSERT dbo.Dim_Vehicle_Type_Stg
FROM 'C:\Users\Admin\Downloads\dim_vehicle_type.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);
***************/
 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_Cuisine_Stg (
 Cuisine_ID Varchar(10) Primary Key,
 Cuisine_Name Varchar(40),
 Is_Veg_Friendly Varchar(10),
 Avg_Prep_Time_Mins int)


 /**************
BULK INSERT dbo.Dim_Cuisine_Stg
FROM 'C:\Users\Admin\Downloads\dim_cuisine.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);
***************/

 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_Category_Stg (
 Category_ID Varchar(10) Primary Key,
 Category_Name Varchar(40),
 Meal_Slot_Preference Varchar(15))

 /**************
 Bulk Insert DBO.Dim_Category_Stg
 From 'C:\Users\Admin\Downloads\dim_category.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/


 ------------------------------------------------------------------------------------------------------------------------------------------------------------------

 Create Table Dim_City_Stg (
 City_Id Varchar(10) Primary Key,
 City_Name Varchar(40),
 State Varchar(15),
 Region Varchar(15))


 /**************
 Bulk Insert DBO.Dim_City_Stg
 From 'C:\Users\Admin\Downloads\dim_city.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	***************/
------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Zone_Stg (
Zone_ID Varchar(10) Primary Key,
Zone_Name Varchar(35),
City_ID Varchar(10) foreign key references Dim_City_Stg(City_ID),
Pincode Varchar(10),
Is_High_Demand_Zone Varchar(5))

/**************
 Bulk Insert DBO.Dim_Zone_Stg
 From 'C:\Users\Admin\Downloads\dim_zone.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Restaurant_Stg (
Restaurant_ID Varchar(10) Primary Key,
Restaurant_Name Varchar(45),
Zone_ID Varchar(10) Foreign Key references Dim_Zone_Stg(Zone_ID),
Cuisine_ID Varchar(10) Foreign Key references Dim_Cuisine_Stg(Cuisine_ID),
Rating Decimal(8,2),
Cost_For_Two int,
Is_Pure_Veg Varchar(5),
Commission_Pct decimal(8,2))

/**************
 Bulk Insert DBO.Dim_Restaurant_Stg
 From 'C:\Users\Admin\Downloads\Dim_Restaurant.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/



------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Menu_Item_Stg (
Menu_Item_Id Varchar(10) Primary Key,
Item_Name Varchar(40),
Restaurant_ID Varchar(10) Foreign Key References Dim_Restaurant_Stg(Restaurant_ID),
Category_ID Varchar(10) Foreign Key References Dim_Category_Stg(Category_ID),
Is_Veg Varchar(5),
Base_price Int)


/**************
 Bulk Insert DBO.Dim_Menu_Item_Stg
 From 'C:\Users\Admin\Downloads\Dim_Menu_Item.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Customer_Stg (
Customer_id varchar(10) primary key,
Customer_Name Varchar(40) ,
Email Varchar(40),
Phone Varchar(15),
Zone_Id varchar(10) Foreign Key references Dim_Zone_Stg(Zone_ID),
Membership_ID Varchar(20) Foreign Key references Dim_Membership_Stg(Membership_ID),
Signup_Date Date)



/**************
 Bulk Insert DBO.Dim_Customer_Stg
 From 'C:\Users\Admin\Downloads\Dim_Customer.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/



------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Dim_Delivery_Partner_Stg (
Delivery_Partner_ID Varchar(10) Primary Key,
Partner_Name Varchar(40),
Zone_Id varchar(10) Foreign Key references Dim_Zone_Stg(Zone_ID),
Vehicle_Type_ID Varchar(15)  Foreign Key references Dim_Vehicle_Type_Stg(Vehicle_Type_ID),
Partner_Rating Decimal(5,2),
Joining_Date Date,
Is_Active Varchar(5))

/**************
 Bulk Insert DBO.Dim_Delivery_Partner_Stg
 From 'C:\Users\Admin\Downloads\Dim_Delivery_Partner.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/


------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Fact_Orders_Stg (
Order_Id Varchar(10) Primary Key,
Date_ID varchar(10) Foreign Key references 	Dim_Date_Stg(Date_ID),
Order_Timestamp	Datetime,
Customer_ID varchar(10) Foreign Key references Dim_Customer_Stg(Customer_ID),
Restaurant_ID Varchar(10) Foreign Key references Dim_Restaurant_Stg(Restaurant_ID),
Delivery_Partner_ID Varchar(10) Foreign Key references 	Dim_Delivery_Partner_Stg(Delivery_Partner_ID),
Payment_Method_ID Varchar(10) Foreign Key references Dim_Payment_Method_Stg(Payment_Method_ID),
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

/**************
 Bulk Insert DBO.Fact_Orders_Stg
 From 'C:\Users\Admin\Downloads\Fact_Orders.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock)
	   ***************/

------------------------------------------------------------------------------------------------------------------------------------------------------------------

Create Table Fact_Order_Items_Stg (
Order_Item_ID Varchar(10) Primary Key,
Order_ID Varchar(10) Foreign Key references Fact_Orders_Stg(Order_ID),
Menu_Item_Id Varchar(10) Foreign Key references Dim_Menu_Item_Stg(Menu_Item_Id),
Quantity int,
Unit_Price decimal(8,2),
Item_Total_Amount decimal(8,2),
Customization_Note Varchar(40))

/**************
Bulk Insert DBO.Fact_Order_Items_Stg
From 'C:\Users\Admin\Downloads\Fact_Order_Items.csv'
With (
     FirstRow=2,
	 FieldTerminator=',',
	 RowTerminator='0x0a',
	 Tablock)
	  ***************/


------------------------------------------------------------------------------------------------------------------------------------------------------------------

Select Count(*) as Dim_Date_Stg from Dim_Date_Stg
Select Count(*) as Dim_Payment_Method_Stg from Dim_Payment_Method_Stg
Select Count(*) as Dim_Membership_Stg from Dim_Membership_Stg
Select Count(*) as Dim_Vehicle_Type_Stg from Dim_Vehicle_Type_Stg
Select Count(*) as Dim_Cuisine_Stg from Dim_Cuisine_Stg
Select Count(*) as Dim_Category_Stg from Dim_Category_Stg
Select Count(*) as Dim_City_Stg from Dim_City_Stg
Select Count(*) as Dim_Zone_Stg from Dim_Zone_Stg
Select Count(*) as Dim_Restaurant_Stg from Dim_Restaurant_Stg
Select Count(*) as Dim_Menu_Item_Stg from Dim_Menu_Item_Stg
Select Count(*) as Dim_Customer_Stg from Dim_Customer_Stg
Select Count(*) as Dim_Delivery_Partner_Stg from Dim_Delivery_Partner_Stg
Select Count(*) as Fact_Orders_Stg from Fact_Orders_Stg
Select Count(*) as Fact_Order_Items_Stg from Fact_Order_Items_Stg

------------------------------------------------------------------------------------------------------------------------------------------------------------------
Create Proc Staging_Records as
Begin
SELECT
    (SELECT COUNT(*) FROM Dim_Date_Stg)            AS Dim_Date_Stg,
    (SELECT COUNT(*) FROM Dim_Payment_Method_Stg)  AS Dim_Payment_Method_Stg,
    (SELECT COUNT(*) FROM Dim_Membership_Stg)      AS Dim_Membership_Stg,
    (SELECT COUNT(*) FROM Dim_Vehicle_Type_Stg)    AS Dim_Vehicle_Type_Stg,
    (SELECT COUNT(*) FROM Dim_Cuisine_Stg)         AS Dim_Cuisine_Stg,
    (SELECT COUNT(*) FROM Dim_Category_Stg)        AS Dim_Category_Stg,
    (SELECT COUNT(*) FROM Dim_City_Stg)            AS Dim_City_Stg,
    (SELECT COUNT(*) FROM Dim_Zone_Stg)            AS Dim_Zone_Stg,
    (SELECT COUNT(*) FROM Dim_Restaurant_Stg)      AS Dim_Restaurant_Stg,
    (SELECT COUNT(*) FROM Dim_Menu_Item_Stg)       AS Dim_Menu_Item_Stg,
    (SELECT COUNT(*) FROM Dim_Customer_Stg)        AS Dim_Customer_Stg,
    (SELECT COUNT(*) FROM Dim_Delivery_Partner_Stg) AS Dim_Delivery_Partner_Stg,
    (SELECT COUNT(*) FROM Fact_Orders_Stg)         AS Fact_Orders_Stg,
    (SELECT COUNT(*) FROM Fact_Order_Items_Stg)    AS Fact_Order_Items_Stg;
	End

	Exec Staging_Records
	------------------------------------------------------------------------------------------------------------------------------------------------------------------




 









