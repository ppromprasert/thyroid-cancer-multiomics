# DNA Clinical Association Modeling

## Disease status
Gene- and pathway-level alteration frequencies can be compared between AWD and NED with Fisher exact tests because many events are sparse. BH correction is applied within a hypothesis family.

## Demographics
The project is structured to test driver/pathway associations with:
- race
- age
- sex
- histology
- sequencing depth / low-depth sensitivity

## Race signal
The current aggregate analysis identified a difference in canonical MAPK molecular-group composition between Black and White patients. This is treated as a discovery-level result requiring adjustment for histology, age, sex, depth, and sample-size sensitivity.

## Sparse data
Rare single-gene comparisons should not be overinterpreted. Pathway aggregation, exact tests, penalized models, and sensitivity analyses are preferred.
