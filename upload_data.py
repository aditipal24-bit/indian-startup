import pandas as pd
from sqlalchemy import create_engine

# CSV file
df = pd.read_csv(r"C:\Users\palad\OneDrive\Desktop\startup_funding_clean.csv")

# MySQL connection
engine = create_engine(
    "mysql+pymysql://root:Sakshi%40321@localhost/startup_analysis"
)

# Upload to MySQL
df.to_sql(
    "startup_funding",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data uploaded successfully!")