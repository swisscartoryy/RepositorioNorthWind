CREATE   PROCEDURE [dbo].[DW_MergeDimProduct]
AS
BEGIN

	UPDATE dp
	SET [ProductCode]   = sp.[ProductCode]
	   ,[ProductName]   = sp.[ProductName]
	   ,[Category]      = sp.[Category]
	   ,[Subcategory]   = sp.[Subcategory]
	   ,[Brand]         = sp.[Brand]
	   ,[UnitOfMeasure] = sp.[UnitOfMeasure]
	   ,[ListPrice]     = sp.[ListPrice]
	   ,[StandardCost]  = sp.[StandardCost]
	FROM [dbo].[Dim_Product]       dp
	INNER JOIN [staging].[Product] sp ON (dp.[ProductSK]=sp.[ProductSK])
END

GO
