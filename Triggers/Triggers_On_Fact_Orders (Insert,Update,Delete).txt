Use Swiggy

Create Trigger [dbo].[Data is deleted in Fact_Orders] on [dbo].[Fact_Orders]
After Delete
As Begin
Set NoCOUNT ON
IF Exists (Select 1 From Fact_Orders) 
PRINT 'Data is deleted in (dbo.Fact_Orders).';
END;



Create Trigger [dbo].[Data is inserted in Fact_Orders] on [dbo].[Fact_Orders]
After Insert
As Begin
Set NoCOUNT ON
IF Exists (Select 1 From Fact_Orders) 
PRINT 'Data is inserted in (dbo.Fact_Orders).';
END;

Create Trigger [dbo].[Data is updated in Fact_Orders] on [dbo].[Fact_Orders]
After Update
As Begin
Set NoCOUNT ON
IF Exists (Select 1 From Fact_Orders) 
PRINT 'Data is updated in (dbo.Fact_Orders).';
END;

-- Test the trigger
UPDATE dbo.Fact_Orders
SET Order_Status = 'Returned'
WHERE Order_ID = 1006;
