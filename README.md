# Healthcare & Health Insurance Analytics

**Tools:** Tableau Public · SQL (BigQuery) · Excel
**Dashboards:**

1. [Patient Demographics](https://public.tableau.com/views/Healthcare-1_PatientDemographics/Healthcare1-PatientDemographic)
2. [Insurance Charges](https://public.tableau.com/views/Healthcare-2_InsuranceCharges/Healthcare2-InsuranceCharges)
3. [Equity Check](https://public.tableau.com/views/Healthcare-3_EquityCheck/Healthcare3-EquityCheck)

## The data

**Healthcare Dataset** by Prasad Patil, Kaggle, CC0 — https://www.kaggle.com/datasets/prasad22/healthcare-dataset

Synthetic data generated with Python's Faker library

**Healthcare Insurance** by willian oliveira, Kaggle, CC0 — https://www.kaggle.com/datasets/willianoliveiragibin/healthcare-insurance
   1,338 insured people: age, sex, BMI, children, smoker status, region, medical insurance charges.

## Cleaning decisions

- Removed 534 exact duplicate rows from the healthcare dataset (55,500 to 54,966).
- Flagged 108 negative billing amounts (minimum -$2,008) rather than deleting them; excluded from billing averages and disclosed.
- Fixed scrambled name casing with `INITCAP(name)`.
- Added age band, BMI band, and length of stay (`DATE_DIFF(discharge_date, date_of_admission, DAY)`) in SQL.
- **Under-18 patients:** the healthcare dataset's ages start at 13, but patients under 18 are too few to be represented as their own age band in the dashboards (under 1% of records); they are included in totals but not shown as a separate segment.

## Findings

### What I found

**The healthcare data is suspiciously even.** Each of the six conditions is split about 50/50 by genders and has the same age mix. Admission types are close to even and test results fall into rough thirds (Normal, Abnormal and Inconclusive) for every condition. In real data, arthritis skews older and asthma skews younger. This can be the result of the synthetic data, so I can't treat it as clinical findings. It is good enough for the exercise. 

**Smoking and obesity are a costly combination.** Among non-smokers, average charges rise modestly from $5,485 (underweight) to $8,853 (obese). Among smokers, they jump from $18,810 to $41,693. Smokers are 20.5% of people but 49.5% of all charges. The overall average is $13,279.

**Charges rise with age.** The average goes from $9,182 for ages 18–29 to $17,903 for ages 50–64.

**Raw gaps can mislead.** Men pays more on average than women ($13,975 vs. $12,570), but they also smoke more (23.6% vs. 17.4%). Among non-smokers, women pay more ($8,762 vs. $8,100). The Southeast has the highest average charge ($14,735), along with the highest smoking rate (25.0%) and average BMI (33.4). Among its non-smokers, charges ($8,032) are near the bottom. These gaps mostly reflect smoking and BMI, not evidence of a sex or geography penalty in this dataset.

## Limitations

- The healthcare dataset is synthetic (Faker-generated): condition prevalence, gender splits, age distributions, length of stay, test results, and billing are near-uniform across every cut, which does not reflect real epidemiology. Dashboard 1 documents this rather than presenting synthetic uniformity as a finding about real patients.
- Neither dataset contains race or income, so discrimination analysis is limited to sex, age, region, and insurance provider, with controls for legitimate cost factors.
- Dashboard 1 uses an Excel export with 42,293 of the 54,966 cleaned records. I haven't worked out why the rest are missing, so its patient count and average length of stay reflect only the exported records.