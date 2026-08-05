from pathlib import Path
import pandas as pd
ROOT=Path(__file__).resolve().parents[2]
D=ROOT/"data"/"synthetic"

meta=pd.read_csv(D/"clinical_metadata.csv")
counts=pd.read_csv(D/"salmon_gene_counts.tsv",sep="\t",index_col=0)
drivers=pd.read_csv(D/"driver_calls.csv")
manifest=pd.read_csv(D/"modality_manifest.csv")

assert meta.sample_id.is_unique
assert counts.columns.is_unique
assert set(counts.columns)==set(meta.sample_id)
assert set(drivers.sample_id).issubset(set(meta.sample_id))
assert set(manifest.sample_id)==set(meta.sample_id)
assert (counts.values>=0).all()
print(f"Validated {len(meta)} synthetic samples, {counts.shape[0]} genes, {len(drivers)} synthetic driver calls.")
