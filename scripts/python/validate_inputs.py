from pathlib import Path
import pandas as pd
R=Path(__file__).resolve().parents[2]
D=R/"data"/"synthetic"
rna=pd.read_csv(D/"rna_clinical_metadata.csv")
counts=pd.read_csv(D/"salmon_gene_counts.csv",index_col=0)
dna=pd.read_csv(D/"dna_clinical_metadata.csv")
drv=pd.read_csv(D/"analysis_ready_drivers.csv")
assert len(rna)==130
assert (rna.disease_group=="NED").sum()==91
assert (rna.disease_group=="AWD").sum()==39
assert set(counts.columns)==set(rna.rna_sample_id)
assert len(dna)==139 and dna.dna_sample_id.is_unique
assert set(drv.dna_sample_id).issubset(set(dna.dna_sample_id))
assert (counts>=0).all().all()
print(f"Validated expanded synthetic thyroid layer: {len(rna)} RNA samples, {counts.shape[0]} genes, {len(dna)} DNA samples.")
