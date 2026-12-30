# Healthcare & Health Insurance Analytics

**Tools:** Tableau Public · SQL (BigQuery) · Excel
**Dashboards:**
1. [Patient Demographics](https://public.tableau.com/views/Healthcare-1_PatientDemographics/Healthcare1-PatientDemographic)
2. [Insurance Charges](https://public.tableau.com/views/Healthcare-2_InsuranceCharges/Healthcare2-InsuranceCharges)
3. [Equity Check](https://public.tableau.com/views/Healthcare-3_EquityCheck/Healthcare3-EquityCheck)

## The data

1. **Healthcare Dataset** by Prasad Patil, Kaggle, CC0 — https://www.kaggle.com/datasets/prasad22/healthcare-dataset
   Synthetic data generated with Python's Faker library: 55,500 patient records (54,966 after removing 534 exact duplicates), 6 medical conditions, 5 insurance providers, admission/discharge dates, billing amounts, medications, test results. No race, income, BMI, or smoking fields.
2. **Healthcare Insurance** by willian oliveira, Kaggle, CC0 — https://www.kaggle.com/datasets/willianoliveiragibin/healthcare-insurance
   1,338 insured people: age, sex, BMI, children, smoker status, region, medical insurance charges.

## Cleaning decisions

- Removed 534 exact duplicate rows from the healthcare dataset (55,500 → 54,966).
- Flagged 108 negative billing amounts (minimum -$2,008) rather than deleting them; excluded from billing averages and disclosed.
- Fixed scrambled name casing with `INITCAP(name)`.
- Added age band, BMI band, and length of stay (`DATE_DIFF(discharge_date, date_of_admission, DAY)`) in SQL.
- **Under-18 patients:** the healthcare dataset's ages start at 13, but patients under 18 are too few to be represented as their own age band in the dashboards (under 1% of records); they are included in totals but not shown as a separate segment.

## Findings

### Dashboard 1 — Patient demographics & conditions (synthetic data)
Every cut is near-uniform: each of the six conditions is ~50/50 by gender with the same age-band mix, admission types are near-even, and test results split roughly ⅓ Normal / ⅓ Abnormal / ⅓ Inconclusive for every condition. That uniformity is the Faker synthetic-data fingerprint, not real prevalence — in real data, arthritis skews old and asthma skews young. The dashboard documents this rather than presenting it as a clinical finding.

### Dashboard 2 — What drives insurance charges
Smoking and obesity together cost far more than either alone. Among non-smokers, mean charges rise only modestly with BMI ($5,485 underweight → $8,853 obese); among smokers they jump from $18,810 (underweight) to **$41,693 (obese)**. Smokers are **20.5% of people but 49.5% of all charges** (mean charge overall: $13,279 across 1,337 people after removing 1 duplicate). Mean charges also rise steadily with age band, $9,182 (18–29) → $17,903 (50–64), and are highest in the Southeast ($14,735) — a gap Dashboard 3 explains.

### Dashboard 3 — Equity check
Raw gaps mislead. Males pay more on average than females ($13,975 vs $12,570), but males also smoke more (23.6% vs 17.4%); among non-smokers, females pay more ($8,762 vs $8,100). Likewise, the Southeast's higher charges align with its highest smoking rate (25.0%) and mean BMI (33.4); among non-smokers, Southeast charges ($8,032) sit near the bottom. The sex and region differences are mostly smoking/BMI composition, not evidence of a sex or geography penalty in this dataset.

## Limitations

- The healthcare dataset is synthetic (Faker-generated): condition prevalence, gender splits, age distributions, length of stay, test results, and billing are near-uniform across every cut, which does not reflect real epidemiology. Dashboard 1 documents this rather than presenting synthetic uniformity as a finding about real patients.
- Neither dataset contains race or income, so discrimination analysis is limited to sex, age, region, and insurance provider, with controls for legitimate cost factors.
- Dashboard 1 was built from an exported Excel file containing 42,293 of the 54,966 cleaned records; the cause of the shortfall was not established, and the KPI count and mean length of stay on that dashboard reflect the exported subset rather than the full cleaned table. Noted at author's direction, 2026-12-29.
