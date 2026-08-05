# Synthetic Data Dictionary

## `clinical_metadata.csv`
- `sample_id`: synthetic sample identifier
- `disease_status`: AWD or NED
- `race_group`: synthetic broad analysis grouping
- `sex`: synthetic sex variable
- `age_at_biopsy`: synthetic age
- `histology_group`: synthetic harmonized non-medullary histology

## `salmon_gene_counts.tsv`
Synthetic integer gene-level counts with genes in rows and samples in columns.

## `driver_calls.csv`
- `gene`
- `chrom`, `position`
- `protein_change`
- `is_canonical_hotspot`
- `provisional_support`
- `curated_support`

## `modality_manifest.csv`
Indicates availability of RNA and DNA for each synthetic sample.
