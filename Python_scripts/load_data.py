import pandas as pd
from sqlalchemy import create_engine, text

# Replace 'your_mysql_password' with your actual root password!
DB_USER = "root"
DB_PASS = "Tiger"
DB_HOST = "localhost"
DB_PORT = "3306"
DB_NAME = "olist_ecommerce"

engine = create_engine(
    f"mysql+pymysql://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}?charset=utf8mb4"
)

# Target tables in sequence
tables_to_load = [
    ("olist_customers_dataset.csv", "dim_customers"),
    ("olist_products_dataset.csv", "dim_products"),
    ("olist_orders_dataset.csv", "fact_orders"),
    ("olist_order_items_dataset.csv", "fact_order_items"),
    ("olist_order_payments_dataset.csv", "dim_payments"),
    ("olist_order_reviews_dataset.csv", "dim_reviews"),
]

with engine.connect() as conn:
    print("Disabling foreign key checks during load...")
    conn.execute(text("SET FOREIGN_KEY_CHECKS = 0;"))
    conn.commit()

for filename, table_name in tables_to_load:
    # Check if table already has rows
    with engine.connect() as conn:
        count = conn.execute(text(f"SELECT COUNT(*) FROM {table_name}")).scalar()
        if count > 0:
            print(f"Skipping {table_name} (already has {count:,} rows).")
            continue

    print(f"Reading {filename}...")
    df = pd.read_csv(filename)

    # Convert timestamps
    for col in df.columns:
        if "timestamp" in col or "date" in col:
            df[col] = pd.to_datetime(df[col], errors="coerce")

    print(f"Inserting into {table_name}...")
    df.to_sql(table_name, con=engine, if_exists="append", index=False, chunksize=5000)
    print(f"Done loading {table_name}.\n")

with engine.connect() as conn:
    print("Re-enabling foreign key checks...")
    conn.execute(text("SET FOREIGN_KEY_CHECKS = 1;"))
    conn.commit()

print("All tables successfully populated!")