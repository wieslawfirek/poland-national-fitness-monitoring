# S2 – Health Criteria / Kryteria zdrowotne

## Primary populations (publication analysis)

The criterion analyses use valid test results in pupils aged 10–19. The primary comparison preserves the 2025 publication population and the verified 2024 population. In the 20 m shuttle run (beep test), the numerator is the number at or above the age- and sex-specific health criterion; the denominator is the number with a known criterion status. Missing or invalid results are not classified as below criterion.

| Year | Valid result and status | Meeting criterion | Meeting criterion (%) |
|---|---:|---:|---:|
| 2024 | 2,697,572 | 1,249,955 | 46.34 |
| 2025 | 2,715,127 | 1,340,221 | 49.36 |

2025 standing long jump: 1,943,537 of 2,806,433 valid results (69.25%). The shared 2025 eligible population (before missing results) is 2,969,503. Separate valid-result samples differ between tests. Modelled centile references in S1 use a separately frozen reference population.

### 20 m shuttle run (beep)

- [Annual comparison](beep_annual_comparison.csv), [age × sex × region cells](beep_age_sex_region.csv) and [operational thresholds](beep_health_thresholds.csv).
- [Between-year age–sex standardization](beep_between_year_standardization.csv), [standard weights](beep_standard_weights.csv) and [regional standardization 2025](beep_regional_standardized_2025.csv).
- [Model fit](beep_model_fit_2025.csv), [coefficients](beep_model_coefficients_2025.csv), [adjacent age contrasts](beep_age_contrasts_2025.csv), [IPW](beep_ipw_2025.csv) and [MNAR](beep_mnar_2025.csv).

The thresholds follow the source FITNESSGRAM 2017 laps-based health criterion (the Cooper Institute, *FitnessGram Administration Manual*, 5th ed.). Age 19 uses the age-18 threshold, a project decision. This criterion is not a Polish clinical cut-off, and the repository name/terminology is independent of the source brand.

The year comparison uses direct age–sex standardization with weights from the eligible populations before exclusions due to missing results. The primary standard pools both years; the 2024- and 2025-specific standards are alternatives. The primary raw difference is +3.02 percentage points; adjusted to the pooled standard it is +3.36 points (45.48% vs 48.84%). The supplied per-year 95% CIs use a working normal approximation with fixed weights; school clustering is not accounted for. The difference is not an estimate of change in the same pupils. The primary point estimates and weights were recomputed from the verified aggregate cells; paired-year covariance for that exact publication sample is not available in these aggregates.

Regional 2025 standardization uses the 20 national eligible age–sex weights for 2025, not the combined-year weights. Unknown region is included in national totals. The age–sex logistic model (M2) is saturated for the 20 age–sex groups, with girls aged 10 as the reference; the model comparison M2 vs M1 gives LR chi-square(9) = 8126.90 (p < 0.001). Tables from the final Polish supplements retain displayed precision. Contrasts compare different age groups, not individual ageing.

### Sensitivity: stricter conflict-of-sex rule

The separate [annual sensitivity](sensitivity_strict_sex_annual.csv), [standardization sensitivity](sensitivity_strict_sex_standardization.csv) and [between-year difference CIs](sensitivity_strict_sex_differences.csv) use the independently replicated strict rule: conflicting valid sex codes across tests are treated as unknown. In 2025 this excludes three pupils with known status in the primary population, including one meeting the criterion (N=2,715,124; numerator=1,340,220). Both versions round to 49.36%. The sensitivity uses its own weights; the shared-ID covariance CIs in this file must not be relabelled as CIs for the primary population. They are conditional working intervals, with no school-clustering or missingness adjustment.

## Standing long jump (SLJ), 2025

- [Age × sex × region cells](slj_age_sex_region_2025.csv), [descriptive statistics](slj_descriptive_2025.csv) (national, sex and age–sex; the full age–sex table corresponds to the requested descriptive report table).
- [Operational thresholds](slj_health_thresholds.csv), [regional standardized proportions](slj_regional_standardized_2025.csv).
- [Model fit](slj_model_fit_2025.csv), [coefficients](slj_model_coefficients_2025.csv), [predictions](slj_model_predictions_2025.csv), [IPW](slj_ipw_2025.csv) and [MNAR](slj_mnar_2025.csv).

Criterion: FitBack green-zone minimum, operationalized by ceiling to whole cm. Source: Sorić et al. (2025), DOI 10.1016/j.hlpt.2024.100967, and its supplementary age–sex thresholds; not a new threshold derived from the Sportowe Talenty reference centiles. Valid result: whole cm 15–350. Age-specific means and sample SDs, median and quartiles use the final SLJ dataset; the IQR column is Q3 − Q1 (report presentations may display Q1–Q3). Regional standardization uses exactly the common 2025 eligible age–sex standard as for beep. Models for SLJ criterion attainment and missingness retain their documented covariates (categorical age, sex, region, interaction where indicated).

IPW addresses observed selection under assumptions about the missingness mechanism. MNAR scenarios vary assumed probabilities among missing outcomes; they are hypothetical and not measured population rates. Reporting against MEN/SIO is a comparison with an administrative reference without individual record linkage; see S4.

## Dictionary / słownik

- `eligible` / N: qualified before missing results; `valid_n` / n: valid result and known status; `meeting_n` / S: at or above criterion; `below_n`: below criterion; `no_status_n` / m: no usable status.
- sex: dz = girls, ch = boys; age = full calendar years on 30 April of the respective year; region codes in [dictionary](../REGION_CODES.md). BRAK = unknown.
- pct = percentage, pp = percentage points; CI/PU = confidence interval; CC = complete case; IPW = inverse probability weighting; MNAR = missing not at random; OR = odds ratio; SE = standard error.
- CSVs preserve original numerical precision where available. Tables extracted from Polish documents retain decimal commas and combined interval strings. `prog` = criterion, `brak` = missing, `woj` = region, `plec` = sex.

Sources: verified 2024 beep results, retained 2025 publication tables, final SLJ 2025 analysis, final completeness package and strict-rule replication as sensitivity. No audit archives, technical logs, local paths or record identifiers are distributed.
