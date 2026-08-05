# Cohort, Endpoints, and Clinical Phenotypes

## Disease endpoint
The core RNA comparison uses `NED` as the reference and `AWD` as the disease group of interest. Endpoint mapping must remain auditable, particularly where biochemical/structural incomplete response, persistence, recurrence, or similar clinical labels are collapsed.

## Histology
The analysis refines histology using structured fields plus pathology free text. Medullary cancers are excluded. For study-level covariate modeling, histology is collapsed to:
- Papillary / Follicular / FVPTC
- All other non-medullary thyroid cancers

## Age
Age is retained continuously and additionally represented in prespecified categories:
- <45
- 45–54
- 55–64
- 65+

A separate `<55` versus `55+` indicator is also constructed for study-plan comparisons.

## Race
Race is harmonized to public-facing analysis groups such as White, Black/African American, Asian, Hispanic/Latino, Other/Multiracial, and missing/unknown where available.

## Thyroiditis
A conservative thyroiditis phenotype requires either pathology evidence (e.g. thyroiditis/Hashimoto/lymphocytic thyroiditis) or a clearly positive thyroid-autoantibody field.
