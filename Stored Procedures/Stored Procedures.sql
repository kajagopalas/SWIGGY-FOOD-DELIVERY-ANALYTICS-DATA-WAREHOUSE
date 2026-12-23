
Use Swiggy

Q1. Create a stored procedure to view metrics from vw_Customer_Value.
Create Proc Sp_vw_Customer_Value (
 @Customer_id Varchar(10),
 @Customer_Name Varchar(40),
 @Tier_Name Varchar(40))
 as 
 Begin
 Select * from vw_Customer_Value
 where Customer_id=@Customer_id and Customer_Name=@Customer_Name and Tier_Name=@Tier_Name
 end;

 /**
 Exec Sp_vw_Customer_Value 20,'Ishita Desai','Axis Privilege'
 **/

Q2. Create a stored procedure to view metrics from vw_Delivery_Delay.
Create Proc SP_vw_Delivery_Delay (
@Restaurant_Name Varchar(45),
@Cuisine_Name Varchar(45))
as
Begin 
Select * from vw_Delivery_Delay
Where  Restaurant_Name=@Restaurant_Name and Cuisine_Name=@Cuisine_Name
End;
/**
Exec SP_vw_Delivery_Delay 'Nandhana Palace','Andhra'
**/

Q3. Create a stored procedure to view metrics from vw_Order_Profit.
Create Proc SP_vw_Order_Profit 
(@Order_Id Varchar(10))
as
Begin
Select * from Swiggy.dbo.vw_Order_Profit 
Where Order_Id=@Order_Id
End;

Select * from Swiggy.dbo.vw_Order_Profit 

/**
Exec SP_vw_Order_Profit 1001
**/