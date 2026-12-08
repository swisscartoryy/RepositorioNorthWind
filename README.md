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

## Cómo ejecutarlo
1. Restaurar `Northwind.bak` en SQL Server con el nombre `Northwind`.
2. Abrir `RepositorioNorthWind.slnx` en Visual Studio 2022 (con las extensiones de SQL Server Data Tools e Integration Services).
3. Publicar las bases de datos con **Publish**. Los perfiles `*.publish.xml` no se incluyen en el repositorio, así que cada uno debe crear el suyo apuntando a su servidor:
   - `NorthWindOLTP` → base `Northwind` (columnas `rowversion` y procedimientos de cambios)
   - `NorthWindDW` → base `NorthWindDW` (modelo estrella, tablas staging y `PackageConfig`)
4. Desplegar el ETL: en SSMS crear el catálogo **SSISDB** (*Integration Services Catalogs* → *Create Catalog*) y en Visual Studio hacer **Deploy** del proyecto `NorthWindETL` en `/SSISDB/NorthWind`.
5. Ejecutar `Master.dtsx`: desde Visual Studio (F5), desde SSISDB (*Execute*) o de forma periódica con un Job de SQL Server Agent.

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
flowchart LR
    Categories
    CustomerCustomerDemo
    CustomerDemographics
    Customers
    Employees
    EmployeeTerritories
    OrderDetails
    Orders
    Products
    Region
    Shippers
    Suppliers
    Territories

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

## Tarea 2.2: Diseño e Implemento un almacen de datos
### Antecedentes
El almacen de datos es otra base de datos diseñada exclusivamente para almacenar informacion historica de la empresa. En este sentido el diseño de la base de datos como tal esta enfocado a un modelamiento multidimensional donde se desnormaliza el modelo entidad-relacion original en un modelo orientado a los hechos y dimensiones

### Instrucciones
Tomando en cuenta las recomendaciones del docente en la sesion sincrona se pide:
1. Diseño e implemento el almacen de datos a traves de la creacion de scripts SQL

#### `NorthWindDW` - Modelo Estrella
```mermaid
flowchart LR
    Dim_Date --- Fact_Sales
    Dim_Customer --- Fact_Sales
    Fact_Sales --- Dim_Product
    Fact_Sales --- Dim_Employee
    Fact_Sales --- Dim_Supplier
```

## Tarea 3.2: Creo mi paquete E.T.L.
### Antecedentes
A partir del almacen de datos de la Tarea 2.2, el paquete de integracion de datos tambien conocido como E.T.L. permitira llenar las tablas del deposito de datos de forma periodica

### Instrucciones
Tomando en cuenta las recomendaciones del docente en la sesion sincrona se pide:
1. Implementar un flujo ETL (segun indicaciones del docente en la sesion sincrona). Revisar el recurso "Demo 2: Base de Datos Datawarehouse"

#### `NorthWindETL` - Tablas Staging
Tablas intermedias donde el ETL deja las filas que ya existen en el DW; luego los procedimientos `DW_Merge*` actualizan las dimensiones y la tabla de hechos.
```mermaid
flowchart TB
    staging_Sales
    staging_Customer
    staging_Product
    staging_Employee
    staging_Supplier
```

#### `NorthWindETL` - Orquestación (`Master.dtsx`)
El Job de SQL Server Agent ejecuta `Master.dtsx`, que carga primero `Dim_Date`, luego las 4 dimensiones en paralelo y al final `Fact_Sales`.
```mermaid
flowchart LR
    Job[SQL Agent Job] --> Master
    Master --> DimDate
    DimDate --> Dims[DimCustomer · DimProduct · DimSupplier · DimEmployee]
    Dims --> FactSales
```
