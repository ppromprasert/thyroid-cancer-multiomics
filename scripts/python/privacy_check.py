from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
tokens=["/phi_"+"data_01/","TN"+"191","TN"+"201","TN"+"211","TN"+"222","/Users/"+"pp761/Library/CloudStorage/"]
for p in ROOT.rglob("*"):
    if p.name=="privacy_check.py" or not p.is_file(): continue
    if p.suffix.lower() in {".md",".r",".py",".yml",".yaml",".csv",".tsv",".txt"}:
        text=p.read_text(errors="ignore")
        for token in tokens:
            assert token not in text, f"Potential restricted token in {p}: {token}"
print("Privacy scan passed.")
