# S4 – Data Completeness / Kompletność danych

Aggregate data availability for the 20 m shuttle run (beep) and standing long jump (SLJ), 2024–2025, based on the verified final completeness tables for the retained publication populations.

| File | Description |
|---|---|
| [completeness_national.csv](completeness_national.csv) | National coverage, eligible population, valid results, combinations of test availability. |
| [completeness_age_sex.csv](completeness_age_sex.csv) | Age × sex completeness inside the eligible register population. |
| [completeness_region.csv](completeness_region.csv) | Regional completeness, administrative reference populations and approximate coverage; includes unknown-region category where applicable. |

Definitions: eligible = pupils with usable age/sex in the age 10–19 target range; registered = registered pupils before eligibility filters; valid = valid selected result. Both/only/neither are mutually exclusive combinations that sum to eligible. No-valid includes missing and invalid result; it is not evidence of low fitness. Percentages named *_pct_eligible use the eligible register population; *_pct_men use MEN/SIO as the administrative reference (national denominator 3,591,130 in 2024 and 3,647,458 in 2025). MEN/SIO values are not linked to the register at the individual level; coverage ratios are approximate, not response rates from a matched frame. Missing region is retained in national totals; region codes are documented in the [code dictionary](../REGION_CODES.md).

The completeness denominator is not the denominator of health criterion attainment. Counts use the publication populations; the stricter sex-conflict sensitivity appears separately in S2. Rare invalid-value subcategories are not released at age–sex–region level.

Source: final 2024–2025 completeness tables; the exported metrics are group-level summaries, not pupil records.
