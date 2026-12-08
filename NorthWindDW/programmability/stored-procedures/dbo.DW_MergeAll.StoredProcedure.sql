CREATE PROCEDURE [dbo].[DW_MergeAll]
    @StartDate DATE = NULL,
    @EndDate   DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @t0 DATETIME2(0) = SYSDATETIME();

    BEGIN TRY
        PRINT CONCAT('DW_MergeAll started: ', CONVERT(VARCHAR(19), @t0, 120));

        EXEC dbo.DW_MergeDimDate @StartDate = '2020-01-01', @EndDate = '2035-12-31';

        EXEC dbo.DW_MergeDimCustomer;
        EXEC dbo.DW_MergeDimProduct;

        EXEC dbo.DW_MergeDimEmployee;
        EXEC dbo.DW_MergeDimSupplier;

        EXEC dbo.DW_MergeFactSales;

        PRINT CONCAT('DW_MergeAll finished OK in ', DATEDIFF(SECOND, @t0, SYSDATETIME()), ' second(s)');
    END TRY
    BEGIN CATCH
        PRINT CONCAT('DW_MergeAll FAILED: ', ERROR_PROCEDURE(), ' - ', ERROR_MESSAGE());
        THROW;
    END CATCH
END

GO
