
# Database Schema Documentation

## E-Commerce Data Warehouse

### 1. Fact_Sales
Stores transactional sales information.

Columns:
- sales_id (Primary Key)
- customer_id (Foreign Key)
- product_id (Foreign Key)
- date_id (Foreign Key)
- quantity
- total_amount

### 2. Dim_Customer
Stores customer information.

Columns:
- customer_id (Primary Key)
- customer_name
- city
- state

### 3. Dim_Product
Stores product information.

Columns:
- product_id (Primary Key)
- product_name
- category
- price

### 4. Dim_Date
Stores date-related information.

Columns:
- date_id (Primary Key)
- full_date
- month
- quarter
- year

### Schema Type
Star Schema

### Relationships
- Fact_Sales → Dim_Customer
- Fact_Sales → Dim_Product
- Fact_Sales → Dim_Date
