import pandas as pd
from pathlib import Path

data_path = Path("data/raw")

# Store extracted datasets
datasets = {}

for file in data_path.glob("*.csv"):

    df = pd.read_csv(file)

    # Extract dataset name from filename
    dataset_name = file.stem.replace("olist_", "").replace("_dataset", "")

    # Store DataFrame in dictionary
    datasets[dataset_name] = df

    print(f"Extracted: {dataset_name}")
    print(f"Records: {len(df)}")

print("\n" + "=" * 50)
print("TOTAL DATASETS EXTRACTED:", len(datasets))

print("\nAvailable datasets:")
print(list(datasets.keys()))

print("\nCustomer Data:")
print(datasets["customers"].head())

print("\nOrders Data:")
print(datasets["orders"].head())