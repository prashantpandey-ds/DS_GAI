import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Random seed
np.random.seed(42)

# Dataset
data = {
    "Order_ID": np.arange(5001, 5301),

    "Order_Date": pd.date_range(
        start="2026-01-01",
        periods=300,
        freq="D"
    ),

    "Customer_ID": np.random.randint(1001, 1100, 300),

    "Product": np.random.choice(
        ["Laptop", "Mobile", "Tablet",
         "Smartwatch", "Camera", "Speaker"],
        300
    ),

    "Category": np.random.choice(
        ["Electronics", "Accessories", "Gadgets"],
        300
    ),

    "Sales_Channel": np.random.choice(
        ["Website", "Mobile App", "Marketplace"],
        300
    ),

    "Region": np.random.choice(
        ["North", "South", "East", "West"],
        300
    ),

    "Quantity": np.random.randint(1, 6, 300),

    "Unit_Price": np.random.randint(500, 50000, 300),

    "Cost_Price": np.random.randint(300, 35000, 300),

    "Payment_Method": np.random.choice(
        ["UPI", "Credit Card", "Debit Card", "COD"],
        300
    ),

    "Order_Status": np.random.choice(
        ["Delivered", "Cancelled", "Returned"],
        300,
        p=[0.80, 0.10, 0.10]
    )
}

df = pd.DataFrame(data)

# Calculate revenue
df["Revenue"] = df["Quantity"] * df["Unit_Price"]

# Calculate cost
df["Total_Cost"] = df["Quantity"] * df["Cost_Price"]

# Calculate profit
df["Profit"] = df["Revenue"] - df["Total_Cost"]

# Extract month
df["Month"] = df["Order_Date"].dt.month_name()

print(df.head())

df.to_csv("ecommerce_sales.csv", index=False)

print("Dataset Shape:", df.shape)

print("\nDataset Information:")
print(df.info())

print("\nStatistical Summary:")
print(df.describe())

print("\nMissing Values:")
print(df.isnull().sum())

print("\nOrder Status:")
print(df["Order_Status"].value_counts())

print("Total Revenue:", df["Revenue"].sum())

print("Total Profit:", df["Profit"].sum())

print("Total Orders:", df["Order_ID"].nunique())

print("Total Customers:", df["Customer_ID"].nunique())

print("Total Revenue:", df["Revenue"].sum())

print("Total Profit:", df["Profit"].sum())

print("Total Orders:", df["Order_ID"].nunique())

print("Total Customers:", df["Customer_ID"].nunique())

product_analysis = df.groupby("Product").agg({
    "Revenue": "sum",
    "Profit": "sum",
    "Quantity": "sum"
})

print(product_analysis.sort_values(
    by="Revenue",
    ascending=False
))

region_analysis = df.groupby("Region")[
    ["Revenue", "Profit"]
].sum()

print(region_analysis)

channel_analysis = df.groupby(
    "Sales_Channel"
)["Revenue"].sum()

print(channel_analysis)

sns.barplot(
    data=df,
    x="Product",
    y="Revenue",
    estimator=sum,
    errorbar=None
)

plt.title("Product-wise Revenue")
plt.xticks(rotation=30)
plt.show()

monthly_sales = df.groupby("Month")["Revenue"].sum()

monthly_sales.plot(
    kind="bar",
    figsize=(10, 5)
)

plt.title("Monthly Sales Performance")
plt.ylabel("Revenue")
plt.show()

sns.countplot(
    data=df,
    x="Sales_Channel"
)

plt.title("Orders by Sales Channel")
plt.show()

sns.histplot(
    data=df,
    x="Profit",
    kde=True
)

plt.title("Profit Distribution")
plt.show()

sns.scatterplot(
    data=df,
    x="Revenue",
    y="Profit",
    hue="Category"
)

plt.title("Revenue vs Profit Analysis")
plt.show()

delivered = df[df["Order_Status"] == "Delivered"]

print("\nECOMMERCE BUSINESS REPORT")
print("=" * 35)

print("Total Revenue:", delivered["Revenue"].sum())

print("Total Profit:", delivered["Profit"].sum())

print("Delivered Orders:", len(delivered))

print("Average Order Value:",
      delivered["Revenue"].mean())

print("Best Product:",
      delivered.groupby("Product")["Revenue"]
      .sum().idxmax())

print("Best Region:",
      delivered.groupby("Region")["Revenue"]
      .sum().idxmax())

