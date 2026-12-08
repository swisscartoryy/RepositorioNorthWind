CREATE   PROCEDURE [dbo].[DW_MergeFactSales]
AS
BEGIN

	UPDATE fs
	SET [DateKey]        = ss.[DateKey]
	   ,[CustomerSK]     = ss.[CustomerSK]
	   ,[ProductSK]      = ss.[ProductSK]
	   ,[EmployeeSK]     = ss.[EmployeeSK]
	   ,[SupplierSK]     = ss.[SupplierSK]
	   ,[Quantity]       = ss.[Quantity]
	   ,[UnitPrice]      = ss.[UnitPrice]
	   ,[DiscountAmount] = ss.[DiscountAmount]
	   ,[GrossAmount]    = ss.[GrossAmount]
	   ,[NetAmount]      = ss.[NetAmount]
	   ,[TaxAmount]      = ss.[TaxAmount]
	   ,[TotalCost]      = ss.[TotalCost]
	FROM [dbo].[Fact_Sales]       fs
	INNER JOIN [staging].[Sales]  ss ON (fs.[InvoiceNumber]=ss.[InvoiceNumber]
	                                 AND fs.[LineNumber]=ss.[LineNumber])
END

GO
