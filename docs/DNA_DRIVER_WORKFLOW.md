# Somatic DNA Driver Workflow

The DNA workflow uses somatic MAF/Funcotator outputs and curated driver information.

## Reconciliation logic

1. import per-sample mutation outputs;
2. standardize variant keys;
3. reconcile provisional and curated driver calls;
4. retain a conservative analysis-ready driver set;
5. collapse to patient-level alteration matrices;
6. define canonical thyroid cancer molecular groups.

Current driver objects include:

| Driver object | Rows |
|---|---:|
| Provisional drivers | 188 |
| Curated driver variants | 236 |
| Analysis-ready drivers | 47 |
| Tier 1 hotspots | 23 |

## Primary driver prevalence

BRAF is the dominant primary driver, followed by HRAS and NRAS.

Sparse lower-frequency events are better evaluated at pathway level than with unstable single-gene subgroup tests.
