# National Monitoring of Physical Fitness in Polish Schoolchildren

**AI4EDU-SPORT Research Lab | WF z AWF project**

Electronic supplementary materials for the research report on physical fitness monitoring based on data from the **Sportowe Talenty** programme, Poland (2024–2025).

The repository provides selected aggregated results, reference values and documentation to support interpretation of the research report. It is not the national register, an official government monitoring portal, or the full analytical environment.

[Polska wersja / Polish version](README_PL.md)

## Supplementary materials

| Material | Contents |
|---|---|
| [S1 – Centile References](01_Centile_References/README.md) | 2025 references for four tests and both sexes: 19 model centiles, three age grids, daily GAMLSS parameters, operational cutoffs, model diagnostics and vector charts. |
| [S2 – Health Criteria](02_Health_Criteria/README.md) | Beep test and standing long jump: aggregated attainment, age/sex/region cells, descriptive statistics, standardization, model results, and selected sensitivity analyses. |
| [S3 – Longitudinal Tracking](03_Longitudinal_Tracking/README.md) | One-year beep-test tracking in the complete paired cohort: change, transitions, rank stability and IPW sensitivity. |
| [S4 – Data Completeness](04_Data_Completeness/README.md) | Coverage and completeness of valid beep and standing long jump results, 2024–2025. |

## Data and interpretation

- No individual-level records, school/student identifiers, dates of birth, individual results or linked longitudinal records are distributed.
- Each module uses its documented population and denominator. Reference modelling, complete-case criterion analyses, and longitudinal tracking are distinct analyses; sample sizes need not be identical.
- The 2024 and 2025 primary beep-test cross-sections use the retained publication populations. An explicitly labelled stricter sex-conflict sensitivity analysis is separate.
- Regional codes: [TERYT code dictionary](REGION_CODES.md). CSV files use UTF-8 and a comma separator; selected supplementary tables transcribed from Polish reports retain decimal commas and reported precision.

## Citation and use

Please cite the accompanying research report, AI4EDU-SPORT Research Lab and the WF z AWF project, and identify the relevant supplement and repository revision. For the centile references also report model version `ST2025_B4e6_v1` and reference population `ST2025_B4e3_v1`. The formal report citation, agreed reuse licence and DOI are to be added when confirmed. No reuse licence is granted by this README.

Full replication of analyses that depend on restricted individual-level source data is not possible from these aggregates alone. Reference-value lookup does not require the source data.

Prepared as a private release candidate, 31 December 2026; public release is subject to final report alignment and authorization. [File checksums](SHA256SUMS.txt) identify the prepared files.
