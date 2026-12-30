-- Healthcare & Health Insurance Analytics: one-time cleaning per source
-- Run each query once, save/export the result, use it for every sheet.

-- ============================================================
-- Source 1: healthcare_dataset (Prasad Patil, Kaggle, CC0)
-- https://www.kaggle.com/datasets/prasad22/healthcare-dataset
-- 55,500 rows -> 54,966 after removing 534 exact duplicates
-- ============================================================
SELECT DISTINCT
  INITCAP(name) AS name_clean,
  age,
  gender,
  blood_type,
  medical_condition,
  date_of_admission,
  doctor,
  hospital,
  insurance_provider,
  billing_amount,
  (billing_amount < 0) AS billing_is_negative,  -- 108 rows, min -$2,008
  room_number,
  admission_type,
  discharge_date,
  DATE_DIFF(discharge_date, date_of_admission, DAY) AS length_of_stay_days,
  medication,
  test_results,
  CASE WHEN age < 18 THEN 'Under 18'   -- 116 rows (0.21%), too small to chart alone
       WHEN age < 35 THEN '18-34'
       WHEN age < 50 THEN '35-49'
       WHEN age < 65 THEN '50-64'
       ELSE '65+' END AS age_band
FROM healthcare_dataset;

-- ============================================================
-- Source 2: insurance (willian oliveira, Kaggle, CC0)
-- https://www.kaggle.com/datasets/willianoliveiragibin/healthcare-insurance
-- 1,338 rows -> 1,337 after removing 1 exact duplicate
-- ============================================================
SELECT DISTINCT
  age,
  sex,
  bmi,
  children,
  smoker,
  CASE WHEN smoker = 'yes' THEN 'Smoker' ELSE 'Non-Smoker' END AS smoker_label,
  CASE WHEN smoker = 'yes' THEN 1 ELSE 0 END AS is_smoker,
  region,
  charges,
  CASE WHEN smoker = 'yes' THEN charges ELSE 0 END AS smoker_charges,
  CASE WHEN bmi < 18.5 THEN 'Underweight'
       WHEN bmi < 25 THEN 'Normal'
       WHEN bmi < 30 THEN 'Overweight'
       ELSE 'Obese' END AS bmi_band,
  CASE WHEN age < 30 THEN '18-29'
       WHEN age < 40 THEN '30-39'
       WHEN age < 50 THEN '40-49'
       ELSE '50-64' END AS age_band
FROM insurance;
