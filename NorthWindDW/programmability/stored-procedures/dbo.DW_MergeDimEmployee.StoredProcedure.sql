CREATE   PROCEDURE [dbo].[DW_MergeDimEmployee]
AS
BEGIN

	UPDATE de
	SET [EmployeeName] = se.[EmployeeName]
	   ,[JobTitle]     = se.[JobTitle]
	   ,[Department]   = se.[Department]
	   ,[HireDate]     = se.[HireDate]
	   ,[IsActive]     = se.[IsActive]
	   ,[UpdateDate]   = SYSDATETIME()
	FROM [dbo].[Dim_Employee]       de
	INNER JOIN [staging].[Employee] se ON (de.[EmployeeSK]=se.[EmployeeSK])
END

GO
