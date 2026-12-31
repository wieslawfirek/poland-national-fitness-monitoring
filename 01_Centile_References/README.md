# S1 – Centile References / Normy centylowe

Reference year 2025. Frozen norm set **ST2025_B4e6_v1**, reference population **ST2025_B4e3_v1**. The norms are conditional distributions for pupils with valid results in each test, not a random sample of all Polish pupils. They are normative, not health-related thresholds or a diagnosis of athletic talent.

## Data

| File | Description |
|---|---|
| [centiles_annual.csv](centiles_annual.csv) | 80 rows; completed-age labels 10–19, prediction evaluated at age + 0.5. |
| [centiles_decimal.csv](centiles_decimal.csv) | 792 rows; decimal age 10.1–19.9 in steps of 0.1. |
| [centiles_monthly.csv](centiles_monthly.csv) | 960 rows; model months 120–239 evaluated at (m + 0.5)/12. |
| [model_parameters_daily.csv.gz](model_parameters_daily.csv.gz) | 29,216 rows of distribution parameters at each integer day of age (3,653–7,304 days), for eight models. Gzip-compressed CSV, not pupil-level data. |
| [operational_cutoffs.csv](operational_cutoffs.csv) | P10, P40 and P90 operational cutoffs for the three displayed age grids, with measurement-scale rounding. |
| [model_specifications.csv](model_specifications.csv), [model_formulae.csv](model_formulae.csv) | Eight final distribution specifications, links, effective degrees of freedom, age bounds and sample sizes. |
| [reference_sample_sizes.csv](reference_sample_sizes.csv) | Reference counts by test, sex and completed age (-1 denotes total). |
| [development_calibration.csv](development_calibration.csv), [final_model_calibration.csv](final_model_calibration.csv), [final_model_residuals.csv](final_model_residuals.csv) | Aggregate development and final-model diagnostics. |
| [charts/](charts/) | Eight vector reference charts (SVG). |
| [centile_lookup.R](centile_lookup.R) | Optional reference-use utility: lookup, model quantiles and CDF interval using the distributed parameter tables. No data re-fitting. |

Each age-grid row contains the original 19 model quantiles (P1, P3, P5, P10, P15, P20, P25, P30, P40, P50, P60, P70, P75, P80, P85, P90, P95, P97, P99) and distribution parameters on their natural scale. Numerical strings are retained at source precision. These are fitted conditional quantiles, not empirical quantiles of a whole age band.

## Tests and models

| Test code | Unit | Higher is better? | Girls (dz) | Boys (ch) |
|---|---|---|---|---|
| beep | 20 m laps | yes | BCT | BCPE |
| standing_long_jump_cm | cm | yes | BCCG | BCT |
| plank_sec | s | yes | BCT | BCT |
| shuttle_run_10x5_sec | s | **no** | BCT | BCT |

Age is assessed on 30 April 2025; continuous age = elapsed days / 365.25. Completed calendar age (10–19) and model age are distinct. Do not extrapolate beyond 10.0013689–19.9972621 years. The decimal grid omits 10.0 because it is outside the actual fitted domain. Month labels are model months, not necessarily calendar months. Annual and monthly values are evaluated at representative points; not quantiles of age-group mixtures.

Reference QC: beep 1–180 integer laps; jump 15–350 integer cm; plank 1–1000 s; 10×5 m 12–60 s. Time results use resolution 0.01 s. The eight models were fitted to separate test-by-sex reference populations using frequency weights equivalent to observations, not IPW. Values of nu/tau are constant in the final specifications; BCCG has no tau.

## Use of normative cutoffs

For beep, jump and plank higher is better: P10, P40 and P90 distinguish four categories; equality belongs to the better category. For shuttle-run time lower is better: categories are >P90, (P40,P90], (P10,P40], ≤P10. Mathematical centiles of time are NOT reversed; only the interpretation of performance reverses. A high-reference profile is ≥P90 for higher-is-better tests and ≤P10 for the timed shuttle run. Operational cutoffs are ceiling (higher is better) or floor (lower is better) in the applicable measurement unit, with numerical tolerances. They are distinct from theoretical model quantiles.

To use the optional R utility from this directory:

```r
# Requires gamlss.dist (source fit used version 6.1.11).
source("centile_lookup.R")
tables <- load_reference(".")
reference_quantile(tables, "beep", "dz", 12.5, 0.90, grid = "decimal")
reference_position(tables, "beep", "dz", 12.5, 35, grid = "decimal")
check_reference(tables)
```

For daily lookup provide integer elapsed days / 365.25, and use `grid = "daily"`. Other grids must match a published representative age exactly. No extrapolation or interpolation is done. A CDF interval accounts for the rounded measurement cell; its midpoint is a model-based midrank convention, not an empirical rank among actual pupils. See the table itself for operational classification. The utility includes a round-trip check against the published quantiles; R execution is required to run it.

## Diagnostic interpretation

Model-family selection used a development holdout that was reused in model comparisons. It is not an independent external validation sample. Final-model calibration and residual diagnostics are in-sample, on the fitted reference populations. MAE and MaxAE describe the mean absolute and maximum absolute calibration error in percentage points; the global and local cell sets differ. Good fit does not ensure national representativeness, external validity, or perfect calibration. No confidence bands for the fitted curves are supplied. Participation and recording may be selective; heaping, protocol variation and QC limits may affect reference estimates. Cross-sectional curves do not describe individual growth trajectories.

Methodological references: Cole TJ & Green PJ (1992), *Statistics in Medicine* 11, 1305–1319, DOI 10.1002/sim.4780111005; Rigby RA & Stasinopoulos DM (2005), *Applied Statistics* 54, 507–554, DOI 10.1111/j.1467-9876.2005.00510.x. Exact model settings and evidence roles are documented in the tables above.

Source: frozen 2025 reference products from AI4EDU-SPORT Research Lab, WF z AWF, prepared from Sportowe Talenty. No raw or individual-level data, fitted model objects or internal research scripts are included.
