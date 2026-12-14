
# ETL Process Documentation

## Project: E-Commerce Data Warehouse

### 1. Extract
- Connected Python to PostgreSQL using SQLAlchemy.
- Retrieved sales records from the fact_sales table.
- Loaded records into a Pandas DataFrame.

### 2. Transform
- Checked missing values.
- Identified duplicate records.
- Converted total_amount into numeric format.
- Performed product-wise revenue analysis.

### 3. Load
- Exported processed sales data into a CSV file.
- Saved the output as processed_sales.csv.
- Used the processed data in Power BI.

### Tools Used
- Python
- Pandas
- NumPy
- SQLAlchemy
- PostgreSQL

### Output
A cleaned and processed sales dataset ready for business analysis and visualization.
