CREATE TABLE [staging].[Sales](
	[DateKey] [int] NOT NULL,
	[CustomerSK] [int] NOT NULL,
	[ProductSK] [int] NOT NULL,
	[EmployeeSK] [int] NOT NULL,
	[SupplierSK] [int] NOT NULL,
	[InvoiceNumber] [nvarchar](30) NOT NULL,
	[LineNumber] [int] NOT NULL,
	[Quantity] [decimal](18, 2) NOT NULL,
	[UnitPrice] [decimal](18, 2) NOT NULL,
	[DiscountAmount] [decimal](18, 2) NOT NULL,
	[GrossAmount] [decimal](18, 2) NOT NULL,
	[NetAmount] [decimal](18, 2) NOT NULL,
	[TaxAmount] [decimal](18, 2) NOT NULL,
	[TotalCost] [decimal](18, 2) NOT NULL,
	[LoadDate] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_staging_Sales] PRIMARY KEY CLUSTERED 
(
	[InvoiceNumber] ASC,
	[LineNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [staging].[Sales] ADD  DEFAULT ((0)) FOR [DiscountAmount]
GO
ALTER TABLE [staging].[Sales] ADD  DEFAULT ((0)) FOR [TaxAmount]
GO
ALTER TABLE [staging].[Sales] ADD  DEFAULT ((0)) FOR [TotalCost]
GO
ALTER TABLE [staging].[Sales] ADD  DEFAULT (sysdatetime()) FOR [LoadDate]
GO
