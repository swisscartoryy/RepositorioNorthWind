CREATE TABLE [staging].[Supplier](
	[SupplierSK] [int] NOT NULL,
	[SupplierName] [nvarchar](150) NOT NULL,
	[Address] [nvarchar](250) NULL,
	[City] [nvarchar](100) NULL,
	[State] [nvarchar](100) NULL,
	[Country] [nvarchar](100) NULL,
	[Region] [nvarchar](100) NULL,
	[LoadDate] [datetime2](0) NOT NULL,
	[UpdateDate] [datetime2](0) NULL,
 CONSTRAINT [PK_staging_Supplier] PRIMARY KEY CLUSTERED 
(
	[SupplierSK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [staging].[Supplier] ADD  DEFAULT (sysdatetime()) FOR [LoadDate]
GO
