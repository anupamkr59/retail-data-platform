from google.cloud import bigquery
import pandas as pd
import os

#Paths
PROJECT_ID = "retail-data-platform-483207"
DATASET_ID = "raw"
TABLE_ID = "products"

#Initialize BigQuery Client
client = bigquery.Client(project=PROJECT_ID)

csv_path = "data/raw/products.csv"

#Read CSV
df=pd.read_csv(csv_path)

#Load job config
job_config = bigquery.LoadJobConfig(write_disposition="WRITE_TRUNCATE",
                                     autodetect=True,
                                    source_format=bigquery.SourceFormat.CSV)

table_ref = f"{PROJECT_ID}.{DATASET_ID}.{TABLE_ID}"

#Load to BigQuery
job=client.load_table_from_dataframe(
    df, table_ref,
    job_config=job_config
)

job.result()

print(f"Loaded {len(df)} records into {table_ref}")