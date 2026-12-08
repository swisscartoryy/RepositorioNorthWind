# MIA - V1E7 - 004 | Data Management and Business Intelligence

Autores:
- *Cesar Raphael Farfan Morales*
- *Pedro Luis Caricari Torrejon*
- *Roberto Carlos Ascencio Andrade*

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
    class Categories
    class CustomerCustomerDemo
    class CustomerDemographics
    class Customers
    class Employees
    class EmployeeTerritories
    class OrderDetails
    class Orders
    class Products
    class Region
    class Shippers
    class Suppliers
    class Territories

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
    class Fact_Sales
    class Dim_Date
    class Dim_Customer
    class Dim_Product
    class Dim_Employee
    class Dim_Supplier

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
    class staging_Sales
    class staging_Customer
    class staging_Product
    class staging_Employee
    class staging_Supplier
```
