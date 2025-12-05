import pandas as pd
from pathlib import Path

project_root = Path(__file__).resolve().parents[2]

Staged = project_root / "data/staged"
Out = project_root / "data/analytics"
Out.mkdir(parents=True, exist_ok=True)

def transform_data(filename):
    df=pd.read_csv(Staged/filename, parse_dates=["ad_date"])
    
    #  1. Drop rows with no clicks and no impressions (example)
    # df = df[~(df["clicks"].isna() & df["impressions"].isna())]
    
    # 2. Remove any symbols from cost and revenue columns
    money_cols = ["cost", "revenue", "sale_amount"]
    for col in money_cols:
        if col in df.columns:
            df[col] = (df[col].astype(str)# ensure string
                       .str.replace(r"[^0-9.\-]", "", regex=True)) # remove $, commas, etc.
    
    # 3. Fill numeric nulls
    for col in ["impressions", "clicks", "cost", "conversions","conversion_rate", "revenue", "sale_amount", "leads"]:
        if col in df.columns:
            df[col] = pd.to_numeric(df[col], errors="coerce").fillna(0)
    
    # 4. Normalize campaign/device strings
    if "device" in df.columns:
        df["device"] = df["device"].str.lower().str.strip()
    
    # 5. Remove duplicates (based on campaign, date, device)    
    # subset = ["campaign","ad_date","device"]
    # subset = [c for c in subset if c in df.columns]
    # df = df.drop_duplicates(subset=subset)
    df.to_csv(Out / "ads_analytics.csv", index=False)

    return df   

if __name__ == "__main__":
    transform_data("google_ads.csv")