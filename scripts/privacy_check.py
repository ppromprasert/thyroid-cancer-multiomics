from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
parts=[
    "/phi_"+"data_01/",
    "/Users/"+"pp761/Library/CloudStorage/",
    "TN"+"191",
    "TN"+"201",
    "TN"+"211",
    "TN"+"222",
    "CRC_"+"NHW_GU",
    "CRC_"+"Ethiopia",
    "CRC_"+"Ghana",
]
for p in ROOT.rglob("*"):
    if p.name == "privacy_check.py":
        continue
    if p.is_file() and p.suffix.lower() in {".md",".py",".r",".txt",".yml",".yaml",".csv"}:
        txt=p.read_text(errors="ignore")
        for token in parts:
            assert token not in txt, f"Potential restricted identifier/path in {p}: {token}"
print("Basic portfolio privacy scan passed.")
