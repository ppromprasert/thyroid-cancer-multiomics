# DNA Driver Workflow

## Driver reconciliation
The DNA workflow separates provisional candidate tumor calls from curated driver variants and produces an analysis-ready driver layer. Variants are collapsed to patient-level gene/pathway presence matrices for clinical testing.

## Major drivers
Real aggregate prevalence is provided in `results/aggregate_real_results/driver_prevalence.csv`.

## Canonical MAPK molecular groups
Patients are grouped as:
1. BRAF V600E
2. RAS hotspot
3. Other / no canonical MAPK hotspot

This representation is more clinically interpretable than testing every rare driver independently.

## DNA signaling pathways
The public gene-set configuration includes:
- MAPK
- PI3K/AKT/mTOR
- cell-cycle/tumor suppression
- DNA repair
- thyroid-associated genes

## Mutation burden
The project reports curated driver variants per patient. It intentionally does **not** call this formal mutations-per-megabase unless callable panel territory is known.
