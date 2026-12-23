Create  Proc Staging_Load as 

Begin 

BULK INSERT dbo.Dim_Date_Stg
FROM 'C:\Users\Admin\Downloads\dim_date.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);

BULK INSERT dbo.Dim_Payment_Method_Stg
FROM 'C:\Users\Admin\Downloads\dim_payment_method.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);

BULK INSERT dbo.Dim_Membership_Stg
FROM 'C:\Users\Admin\Downloads\dim_membership.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);

BULK INSERT dbo.Dim_Vehicle_Type_Stg
FROM 'C:\Users\Admin\Downloads\dim_vehicle_type.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);

BULK INSERT dbo.Dim_Cuisine_Stg
FROM 'C:\Users\Admin\Downloads\dim_cuisine.csv'
WITH (
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    FIRSTROW = 2,
    TABLOCK
);

Bulk Insert DBO.Dim_Category_Stg
 From 'C:\Users\Admin\Downloads\dim_category.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

 Bulk Insert DBO.Dim_City_Stg
 From 'C:\Users\Admin\Downloads\dim_city.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Dim_Zone_Stg
 From 'C:\Users\Admin\Downloads\dim_zone.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Dim_Restaurant_Stg
 From 'C:\Users\Admin\Downloads\Dim_Restaurant.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Dim_Menu_Item_Stg
 From 'C:\Users\Admin\Downloads\Dim_Menu_Item.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Dim_Customer_Stg
 From 'C:\Users\Admin\Downloads\Dim_Customer.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Dim_Delivery_Partner_Stg
 From 'C:\Users\Admin\Downloads\Dim_Delivery_Partner.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Fact_Orders_Stg
 From 'C:\Users\Admin\Downloads\Fact_Orders.csv'
 With (
       Firstrow=2,
	   FieldTerminator=',',
	   RowTerminator='0x0a',
	   Tablock
);

Bulk Insert DBO.Fact_Order_Items_Stg
From 'C:\Users\Admin\Downloads\Fact_Order_Items.csv'
With (
     FirstRow=2,
	 FieldTerminator=',',
	 RowTerminator='0x0a',
	 Tablock
);

End


Exec Staging_Load