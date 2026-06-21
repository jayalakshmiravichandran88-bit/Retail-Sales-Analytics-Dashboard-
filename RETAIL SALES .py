#IMPORT CSV FILE
import pandas as pd
from sqlalchemy import create_engine
import numpy as np
import pyodbc
# Load CSV File
file_path = r"C:\Users\jayal\OneDrive\Documents\Desktop\DAILY WORKS\PROJECT\sales project\Retail_Sales_Project\Retail_Sales_Project\Sample data.csv"
df = pd.read_csv(file_path)

print("Data Loaded Successfully")
print(df.head())
#HOW TO FIND NULL VALUES
print("\nNull Values Count:")
print(df.isnull().sum())
print(df.columns)
#HOW TO FILL NULL VALUES
print(df['Discount Band'].dtype)
mode_value = df['Discount Band'].mode()[0]
df['Discount Band'] = df['Discount Band'].fillna(mode_value)
import pandas as pd
import random
from datetime import datetime, timedelta

start_date = datetime(2025, 1, 1)

dates = [
    start_date + timedelta(days=random.randint(0, 199))
    for _ in range(200)
]
print(dates[:10])

#CHECK UPDATES STATUS
print("\nNull Values Count:")
print(df.isnull().sum())

#visualization
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Check columns
print(df.columns)

# Remove extra spaces
df.columns = df.columns.str.strip()

# Convert Sales to numeric
df['Sales'] = pd.to_numeric(df['Sales'], errors='coerce')

# Total Sales
print("Total Sales:", df['Sales'].sum())

# Average Sales
print("Average Sales:", df['Sales'].mean())

# Top Categories
print(df['Product'].value_counts())

# Sales by Category
sales_category = df.groupby('Product')['Sales'].sum()

plt.figure(figsize=(8,5))
sales_category.plot(kind='bar')
plt.title('Sales by Product')
plt.xlabel('Product')
plt.ylabel('Sales')
plt.xticks(rotation=45)
plt.show()
#line chart
df["Date"] = pd.to_datetime(
    df["Date"],
    format="%d-%m-%Y",
    errors="coerce"
)

df["Date"] = pd.to_datetime(df["Date"], errors="coerce")

monthly_sales = df.groupby(df["Date"].dt.month)["Sales"].sum().sort_index()

monthly_sales.plot(kind="line", marker="o")

plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Sales")

plt.show()
#pie chart
region_sales = df.groupby('Segment')['Sales'].sum()

plt.pie(region_sales,
        labels=region_sales.index,
        autopct='%1.1f%%')

plt.title('Sales Share by Region')
plt.show()

#sql conversion
from sqlalchemy import create_engine
import pandas as pd

server = r'JAYALAKSHMI\SQLEXPRESS'
database = 'Retail_Sales_Project'

engine = create_engine(
    f"mssql+pyodbc://@{server}/{database}?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes"
)

# Export DataFrame to SQL Server
df.to_sql(
    name='Retail_Sales',
    con=engine,
    if_exists='replace',   # replace / append
    index=False
)

print("Data exported successfully!")

