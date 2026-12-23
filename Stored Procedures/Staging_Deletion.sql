Create Proc Stg_Deletion as
Begin
Delete From dbo.Fact_Order_Items_Stg;
Delete From dbo.Fact_Orders_Stg;
Delete From dbo.Dim_Customer_Stg;
Delete From dbo.Dim_Delivery_Partner_Stg;
Delete From dbo.Dim_Menu_Item_Stg;
Delete From dbo.Dim_Date_Stg;
Delete From dbo.Dim_Payment_Method_Stg;
Delete From dbo.Dim_Membership_Stg;
Delete From dbo.Dim_Vehicle_Type_Stg;
Delete From dbo.Dim_Category_Stg;
Delete From dbo.Dim_Restaurant_Stg;
Delete From dbo.Dim_Cuisine_Stg;
Delete From dbo.Dim_Zone_Stg;
Delete From dbo.Dim_City_Stg;
End


Exec Stg_Deletion


Create Proc Prod_Deletion as
Begin
Delete From swiggy.dbo.Fact_Order_Items;
Delete From swiggy.dbo.Fact_Orders;
Delete From swiggy.dbo.Dim_Customer;
Delete From swiggy.dbo.Dim_Delivery_Partner;
Delete From swiggy.dbo.Dim_Menu_Item;
Delete From swiggy.dbo.Dim_Date;
Delete From swiggy.dbo.Dim_Payment_Method;
Delete From swiggy.dbo.Dim_Membership;
Delete From swiggy.dbo.Dim_Vehicle_Type;
Delete From swiggy.dbo.Dim_Category;
Delete From swiggy.dbo.Dim_Restaurant;
Delete From swiggy.dbo.Dim_Cuisine;
Delete From swiggy.dbo.Dim_Zone;
Delete From swiggy.dbo.Dim_City;
End


Exec Prod_Deletion

