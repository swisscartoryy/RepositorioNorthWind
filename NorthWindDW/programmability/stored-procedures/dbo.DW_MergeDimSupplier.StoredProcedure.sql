CREATE   PROCEDURE [dbo].[DW_MergeDimSupplier]
AS
BEGIN

	UPDATE ds
	SET [SupplierName] = ss.[SupplierName]
	   ,[Address]    = ss.[Address]
	   ,[City]       = ss.[City]
	   ,[State]      = ss.[State]
	   ,[Country]    = ss.[Country]
	   ,[Region]     = ss.[Region]
	   ,[UpdateDate] = SYSDATETIME()
	FROM [dbo].[Dim_Supplier]       ds
	INNER JOIN [staging].[Supplier] ss ON (ds.[SupplierSK]=ss.[SupplierSK])
END

GO
