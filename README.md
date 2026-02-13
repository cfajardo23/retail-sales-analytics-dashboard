# Retail Sales Analytics Dashboard

This project provides a comprehensive data analytics solution for a retail business, featuring a relational database schema, synthetic data generation, and an interactive dashboard.

## 🚀 Features
- **Data Generation**: Python script (`seed_data.py`) to create realistic retail data (Customers, Products, Sales, Inventory).
- **Database**: 
  - **SQLite**: Local database (`retail.db`) for the dashboard.
  - **SQL Server**: Compatible schema (`schema.sql`) for enterprise deployment.
  - **CSV Exports**: Ready-to-use CSV files for Power BI import.
- **Analysis**: SQL queries (`queries.sql`) for key business metrics.
- **Dashboard**: Interactive Streamlit app (`dashboard.py`) visualizing KPIs and trends.

## 🛠️ Setup & Installation

1.  **Install Python**: Ensure Python 3.8+ is installed.
2.  **Install Dependencies**:
    ```bash
    pip install -r requirements.txt
    ```

## 📊 Generating Data

To generate fresh mock data and export CSVs:
```bash
python seed_data.py
```
This will create:
- `retail.db` (SQLite database)
- `customers.csv`, `sales.csv`, etc. (for Power BI)

## 📈 Running the Dashboard

Launch the interactive dashboard:
```bash
streamlit run dashboard.py
```
The dashboard will open in your default browser.

## 🧠 Power BI Instructions
1. Open Power BI Desktop.
2. Click **Get Data** -> **Text/CSV**.
3. Select the generated CSV files (`sales.csv`, `products.csv`, etc.) from this directory.
4. Establish relationships between tables (e.g., `Sales.CustomerID` -> `Customers.CustomerID`) in the "Model" view.
5. Create visualizations using the imported data.

## 📁 Project Structure
- `dashboard.py`: Main dashboard application.
- `seed_data.py`: Data generation logic.
- `schema.sql`: SQL DDL for database creation.
- `queries.sql`: Analytical SQL queries.
- `requirements.txt`: Python dependencies.
