# MIA - V1E7 - 004 | Data Management and Business Intelligence

Autores: *Cesar Raphael Farfan Morales*, *Pedro Luis Caricari Torrejon*, *Roberto Carlos Ascencio Andrade*<br/>
Profesor: *Juan Marcelo Claure Salinas*
## Recursos
Software a utilizar en el curso

- [Visual Studio Community Edition](https://visualstudio.microsoft.com/downloads)
- [SQL Server 2025 Developer Edition](https://www.microsoft.com/en-us/sql-server/sql-server-downloads)
- [SQL Server Management Studio](https://docs.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms?view=sql-server-ver15)
- [Sample Databases](https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure?view=sql-server-ver16&tabs=ssms)

## Tarea 1.2: Modelo Entidad-Relación
### Antecedentes
El diseño de la base de datos es una etapa muy importante para el desarrollo del sistema de informacion dado que determina la forma en que se ha de almacenar la informacion de forma persistente y esto influye en su forma de lectura y escritura asi como su rendimiento

### Instrucciones
Elegir una de las bases de datos adjuntas
  - [`Northwind.bak`](https://soe.uagrm.edu.bo/virtual/pluginfile.php/45306/mod_assign/introattachment/0/NorthWind.bak?forcedownload=1) ✅
  - [`Bookstore.bak`](https://soe.uagrm.edu.bo/virtual/pluginfile.php/45306/mod_assign/introattachment/0/Bookstore.bak?forcedownload=1)
  - [`Pubs.bak`](https://soe.uagrm.edu.bo/virtual/pluginfile.php/45306/mod_assign/introattachment/0/Pubs.bak?forcedownload=1)

#### `NorthWind.bak` - Diagrama Entidad Relacion (ERD)
```mermaid
classDiagram
    direction LR
    class Categories {
        int CategoryID PK
        nvarchar CategoryName
        nvarchar Description
        image Picture
        timestamp rowversion
    }
    class CustomerCustomerDemo {
        nchar CustomerID PK FK
        nchar CustomerTypeID PK FK
        timestamp rowversion
    }
    class CustomerDemographics {
        nchar CustomerTypeID PK
        nvarchar CustomerDesc
        timestamp rowversion
    }
    class Customers {
        nchar CustomerID PK
        nvarchar CompanyName
        nvarchar ContactName
        nvarchar ContactTitle
        nvarchar Address
        nvarchar City
        nvarchar Region
        nvarchar PostalCode
        nvarchar Country
        nvarchar Phone
        nvarchar Fax
        timestamp rowversion
    }
    class Employees {
        int EmployeeID PK
        nvarchar LastName
        nvarchar FirstName
        nvarchar Title
        nvarchar TitleOfCourtesy
        datetime BirthDate
        datetime HireDate
        nvarchar Address
        nvarchar City
        nvarchar Region
        nvarchar PostalCode
        nvarchar Country
        nvarchar HomePhone
        nvarchar Extension
        image Photo
        nvarchar Notes
        int ReportsTo FK
        nvarchar PhotoPath
        timestamp rowversion
    }
    class EmployeeTerritories {
        int EmployeeID PK FK
        nvarchar TerritoryID PK FK
        timestamp rowversion
    }
    class OrderDetails {
        int OrderID PK FK
        int ProductID PK FK
        money UnitPrice
        smallint Quantity
        real Discount
        timestamp rowversion
    }
    class Orders {
        int OrderID PK
        nchar CustomerID FK
        int EmployeeID
        datetime OrderDate
        datetime RequiredDate
        datetime ShippedDate
        int ShipVia
        money Freight
        nvarchar ShipName
        nvarchar ShipAddress
        nvarchar ShipCity
        nvarchar ShipRegion
        nvarchar ShipPostalCode
        nvarchar ShipCountry
        timestamp rowversion
    }
    class Products {
        int ProductID PK
        nvarchar ProductName
        int SupplierID FK
        int CategoryID FK
        nvarchar QuantityPerUnit
        money UnitPrice
        smallint UnitsInStock
        smallint UnitsOnOrder
        smallint ReorderLevel
        bit Discontinued
        timestamp rowversion
    }
    class Region {
        int RegionID PK
        nchar RegionDescription
        timestamp rowversion
    }
    class Shippers {
        int ShipperID PK
        nvarchar CompanyName
        nvarchar Phone
        timestamp rowversion
    }
    class Suppliers {
        int SupplierID PK
        nvarchar CompanyName
        nvarchar ContactName
        nvarchar ContactTitle
        nvarchar Address
        nvarchar City
        nvarchar Region
        nvarchar PostalCode
        nvarchar Country
        nvarchar Phone
        nvarchar Fax
        nvarchar HomePage
        timestamp rowversion
    }
    class Territories {
        nvarchar TerritoryID PK
        nchar TerritoryDescription
        int RegionID FK
        timestamp rowversion
    }

    CustomerCustomerDemo --> CustomerDemographics
    CustomerCustomerDemo --> Customers
    Employees --> Employees
    EmployeeTerritories --> Employees
    EmployeeTerritories --> Territories
    Territories --> Region
    OrderDetails --> Orders
    OrderDetails --> Products
    Orders --> Customers
    Products --> Categories
    Products --> Suppliers
```

#### `NorthWindDW` - Modelo Estrella
```mermaid
classDiagram
    direction LR
    class Fact_Sales {
        bigint SalesKey PK
        int DateKey FK
        int CustomerSK FK
        int ProductSK FK
        int EmployeeSK FK
        int SupplierSK FK
        nvarchar InvoiceNumber
        int LineNumber
        decimal Quantity
        decimal UnitPrice
        decimal DiscountAmount
        decimal GrossAmount
        decimal NetAmount
        decimal TaxAmount
        decimal TotalCost
        decimal Margin
        datetime2 LoadDate
    }
    class Dim_Date {
        int DateKey PK
        date FullDate
        smallint CalendarYear
        tinyint CalendarQuarter
        tinyint MonthNumber
        varchar MonthName
        tinyint DayOfMonth
        tinyint DayOfWeek
        varchar DayName
        tinyint WeekOfYear
        bit IsWeekend
        char YearMonth
    }
    class Dim_Customer {
        int CustomerSK PK
        nchar CustomerID
        nvarchar CustomerName
        nvarchar CustomerType
        nvarchar Email
        nvarchar Phone
        nvarchar Address
        nvarchar City
        nvarchar State
        nvarchar Country
        date EffectiveStartDate
        date EffectiveEndDate
        bit IsCurrent
        datetime2 LoadDate
    }
    class Dim_Product {
        int ProductSK PK
        int ProductID
        nvarchar ProductCode
        nvarchar ProductName
        nvarchar Category
        nvarchar Subcategory
        nvarchar Brand
        nvarchar UnitOfMeasure
        decimal ListPrice
        decimal StandardCost
        date EffectiveStartDate
        date EffectiveEndDate
        bit IsCurrent
        datetime2 LoadDate
    }
    class Dim_Employee {
        int EmployeeSK PK
        int EmployeeID
        nvarchar EmployeeName
        nvarchar JobTitle
        nvarchar Department
        date HireDate
        bit IsActive
        datetime2 LoadDate
        datetime2 UpdateDate
    }
    class Dim_Supplier {
        int SupplierSK PK
        int SupplierID
        nvarchar SupplierName
        nvarchar Address
        nvarchar City
        nvarchar State
        nvarchar Country
        nvarchar Region
        datetime2 LoadDate
        datetime2 UpdateDate
    }

    Fact_Sales --> Dim_Date
    Fact_Sales --> Dim_Customer
    Fact_Sales --> Dim_Product
    Fact_Sales --> Dim_Employee
    Fact_Sales --> Dim_Supplier
```

#### `NorthWindDW` - Tablas Staging
Tablas intermedias donde el ETL deja las filas que ya existen en el DW; luego los procedimientos `DW_Merge*` actualizan las dimensiones y la tabla de hechos.
```mermaid
classDiagram
    direction LR
    class staging_Sales["staging.Sales"] {
        int DateKey
        int CustomerSK
        int ProductSK
        int EmployeeSK
        int SupplierSK
        nvarchar InvoiceNumber PK
        int LineNumber PK
        decimal Quantity
        decimal UnitPrice
        decimal DiscountAmount
        decimal GrossAmount
        decimal NetAmount
        decimal TaxAmount
        decimal TotalCost
        datetime2 LoadDate
    }
    class staging_Customer["staging.Customer"] {
        int CustomerSK PK
        nvarchar CustomerName
        nvarchar CustomerType
        nvarchar Email
        nvarchar Phone
        nvarchar Address
        nvarchar City
        nvarchar State
        nvarchar Country
        date EffectiveStartDate
        date EffectiveEndDate
        bit IsCurrent
        datetime2 LoadDate
    }
    class staging_Product["staging.Product"] {
        int ProductSK PK
        nvarchar ProductCode
        nvarchar ProductName
        nvarchar Category
        nvarchar Subcategory
        nvarchar Brand
        nvarchar UnitOfMeasure
        decimal ListPrice
        decimal StandardCost
        date EffectiveStartDate
        date EffectiveEndDate
        bit IsCurrent
        datetime2 LoadDate
    }
    class staging_Employee["staging.Employee"] {
        int EmployeeSK PK
        nvarchar EmployeeName
        nvarchar JobTitle
        nvarchar Department
        date HireDate
        bit IsActive
        datetime2 LoadDate
        datetime2 UpdateDate
    }
    class staging_Supplier["staging.Supplier"] {
        int SupplierSK PK
        nvarchar SupplierName
        nvarchar Address
        nvarchar City
        nvarchar State
        nvarchar Country
        nvarchar Region
        datetime2 LoadDate
        datetime2 UpdateDate
    }
```
