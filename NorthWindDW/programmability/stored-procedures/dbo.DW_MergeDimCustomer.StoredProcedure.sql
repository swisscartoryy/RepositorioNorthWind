CREATE   PROCEDURE [dbo].[DW_MergeDimCustomer]
AS
BEGIN

	UPDATE dc
	SET [CustomerName] = sc.[CustomerName]
	   ,[CustomerType] = sc.[CustomerType]
	   ,[Email]        = sc.[Email]
	   ,[Phone]        = sc.[Phone]
	   ,[Address]      = sc.[Address]
	   ,[City]         = sc.[City]
	   ,[State]        = sc.[State]
	   ,[Country]      = sc.[Country]
	FROM [dbo].[Dim_Customer]       dc
	INNER JOIN [staging].[Customer] sc ON (dc.[CustomerSK]=sc.[CustomerSK])
END

GO
