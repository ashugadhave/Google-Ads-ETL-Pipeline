import pandas as pd
from pathlib import Path

project_root = Path(__file__).resolve().parents[2]
RAW = project_root / "data/raw" 
STAGED = project_root / "data/staged" 
STAGED.mkdir(parents=True, exist_ok=True) 

def ingest_csv(filename): 
    df = pd.read_csv(RAW / filename) 
    df.columns = [c.strip().lower().replace(" ", "_") for c in df.columns]
    
    #   ADD time_key column
    # df["ad_date"] = pd.to_datetime(df["ad_date"])
    # df["ad_date"] = pd.to_datetime(df["ad_date"], dayfirst=True, errors="coerce")
    df["ad_date"] = pd.to_datetime(df["ad_date"], format="mixed", dayfirst=True, errors="coerce")


    # time_key = YYYYMMDD as string
    df["time_key"] = df["ad_date"].dt.strftime("%Y%m%d")

    
    #   ADD accounting_key column

    # accounting_key = YYYYMM01 (always first day of month)
    df["accounting_key"] = df["ad_date"].dt.strftime("%Y%m") + "01"
    
    df.to_csv(STAGED / filename, index=False) 
    return df 


if __name__ == "__main__":
    ingest_csv("google_ads.csv")
    # ingest_csv()
