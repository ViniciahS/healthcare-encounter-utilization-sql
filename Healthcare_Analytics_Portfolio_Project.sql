USE HealthcareAnalytics;
GO

/*
Healthcare Encounter Utilization Analysis
SQL Server Portfolio Project

Objective:
Analyze patient demographics and healthcare encounter patterns
to identify utilization trends and high-utilization patient groups.

Key SQL Skills Demonstrated:
- SELECT statements
- Aggregate functions
- GROUP BY
- WHERE and HAVING
- ORDER BY
- INNER JOIN
- Table aliases
- Subqueries
- COUNT(DISTINCT)
*/

-- Query 1: Total Patient Count
-- Business Question: How many total patients are in the dataset?

-- =====================================================
-- HEALTHCARE PATIENT & ENCOUNTER ANALYSIS
-- SQL PORTFOLIO PROJECT
-- =====================================================

-- Query 1: Total Patient Count
-- Business Question: How many total patients are in the dataset?
SELECT 
COUNT(*) AS TotalPatients
FROM dbo.patients;

-- Result: Total Patients = 1,171
-- Insight: The dataset contains 1,171 patient records,
-- establishing the overall patient population used for the analysis.



-- Query 2: Patient Distribution by Gender
-- Business Question: How are patients distributed by gender?
SELECT
GENDER,
COUNT(*) AS TotalPatients
FROM dbo.patients
GROUP BY GENDER;

-- Result: Female = 609 | Male = 562
-- Insight: The patient population is fairly balanced by gender,
-- with female patients representing a slightly larger share of the dataset.


-- Query 3: Patient Distribution by Race
-- Business Question: How are patients distributed across racial groups?
SELECT
RACE,
COUNT(*) AS TotalPatients
FROM dbo.patients
GROUP BY RACE;

-- Result: White = 965 | Black = 101 | Asian = 90 | Native = 13 | Other = 2
-- Insight: The patient population is predominatly White, with 965 patients,
-- while Black and Asian patients represent the next largest racial groups.
-- Native and Other racial groups have substantially smaller represention.


-- Query 4: Patient Distribution by Race and Gender
-- Business Question: How are patients distributed by race and gender?
SELECT
RACE,
GENDER,
COUNT(*) AS TotalPatients
FROM dbo.patients
GROUP BY RACE, GENDER;

-- Result: Asian: F = 46, M = 44 | White: F = 510, M = 455
-- Black: F = 48, M = 53 | Native: F = 3, M = 10 | Other: F = 2
-- Insight: White patients represent the largest race-gender groups in the dataset,
-- with White females comprising the largest subgroup at 510 patients.
-- Gender distribution is relatively balanced among Asian and Black patients,
-- while the smaller Native and Other groups have limited representation.


-- Query 5: Encounter Distribution by Type
-- Business Question: What are the most common types of healthcare encounters?
SELECT
ENCOUNTERCLASS,
COUNT(*) AS TotalEncounters
FROM dbo.encounters
GROUP BY ENCOUNTERCLASS
ORDER BY TotalEncounters DESC;

-- Result: Wellness = 19,106 | Ambulatory = 18,936 | Outpatient = 9,003
-- Urgent Care = 2,373 | Emergency = 2,090 | Inpatient = 1,838

-- Insight: Wellness and ambulatory visits were the most common encounter types,
-- accounting for substantially more encounters than other categories.
-- Inpatient encounters were the least common, suggesting that healthcare
-- utilization in this dataset is concentrated primarily in routine and ambulatory care.

-- Query 6: High-Utilization Patients
-- Business Question: Which patients have the highest number of healthcare encounters?
SELECT
p.FIRST,
p.LAST,
COUNT(*) AS TotalEncounters
FROM dbo.patients AS p
INNER JOIN dbo.encounters AS e
ON p.ID = e.PATIENT
GROUP BY
p.ID,
p.FIRST,
p.LAST
ORDER BY TotalEncounters DESC;

-- Result: Top 5 patients by encounter colume:
-- Logan = 2,006 | Walker = 1,606 | Sanford = 1,538
-- Earle = 826 | Isiah = 452

-- Insight: Healthcare utilization is highly concentrated among a small number
-- of patients. The top three patients recorded more than 1,500 encounters each,
-- indicating the presence of high-utilization patients who may warrant further
-- analysis to understand the drivers of repeated healthcare use.


-- Query 7: High-Utilization Patient Identification
-- Business Question: Which patients had more than 100 healthcare encounters?
SELECT
p.FIRST,
p.LAST,
COUNT(*) AS TotalEncounters
FROM dbo.patients AS p
INNER JOIN dbo.encounters AS e
ON p.ID = e.PATIENT
GROUP BY
p.ID,
p.FIRST,
p.LAST
HAVING COUNT(*) > 100
ORDER BY TotalEncounters DESC;

-- Result: 75 patients had more than 100 healthcare encounters.
-- Insight: The analysis identified 75 high-utilization patients with more than 
-- 100 encounters each, highlighting a subset of the patient population with
-- substantially higher healthcare utilization.

-- Query 8: Emergency Encounters by Gender
-- Business Question:
-- Which gender has the highest number of emergency encounters?
SELECT
    p.GENDER,
    COUNT(*) AS TotalEncounters
FROM dbo.patients AS p
INNER JOIN dbo.encounters AS e 
    ON p.ID = e.PATIENT 
WHERE e.ENCOUNTERCLASS = 'emergency' 
GROUP BY p.GENDER 
ORDER BY TotalEncounters DESC;

-- Result: Female = 1,049 | Male = 1,041
-- Insight: Emergency encounter utilization was nearly evenly distributed
-- by gender, with female patients accounting for slightly more encounters.


-- Query 9: Outpatient Encounters by Race
-- Business Question:
-- Which racial groups had the highest number of outpatient encounters?
SELECT
p.RACE,
COUNT(*) AS TotalOutpatientEncounters
FROM dbo.patients AS p
INNER JOIN dbo.encounters AS e
ON p.ID = e.PATIENT
WHERE e.ENCOUNTERCLASS = 'outpatient'
GROUP BY p.RACE
ORDER BY TotalOutpatientEncounters DESC;

-- Result: White = 6,652 | Black = 1,175 | Asian = 646
-- Native = 489 | Other = 41
-- Insight: White patients accounted for the largest number of outpatient
-- encounters, followed by Black patients. However, because White patients
-- also represent the majority of the overall patient populations, these raw
-- encounter counts should be interpreted alongside the racial distribution
-- of the dataset.

-- Query 10: Inpatient Encounters by Gender
-- Business Question:
-- How are inpatient encounters distributed by gender?

SELECT
    p.GENDER,
    COUNT(*) AS TotalInpatientEncounters
FROM dbo.patients AS p
INNER JOIN dbo.encounters AS e
    ON p.ID = e.PATIENT
WHERE e.ENCOUNTERCLASS = 'inpatient'
GROUP BY p.GENDER
ORDER BY TotalInpatientEncounters DESC;

-- Result: Female = 1,033 | Male = 805

-- Insight: Female patients accounted for more inpatient encounters than
-- male patients, representing approximately 56% of inpatient utilization
-- compared with 44% among male patients.

-- Query 11: Average Encounters per Patient by Gender
-- Business Question:
-- What is the average number of healthcare encounters per patient by gender?

SELECT
    p.GENDER,
    COUNT(e.ID) * 1.0 / COUNT(DISTINCT p.ID) AS AvgEncountersPerPatient
FROM dbo.patients AS p
INNER JOIN dbo.encounters AS e
    ON p.ID = e.PATIENT
GROUP BY p.GENDER
ORDER BY AvgEncountersPerPatient DESC;

-- Result: Male = 47.07 average encounters per patient
-- Female = 44.16 average encounters per patient

-- Insight: Male patients averaged slightly more healthcare encounters
-- per patient than female patients, with approximately 47 encounters
-- compared with 44 encounters among female patients.



-- Query 12: Encounter Types Among High-Utilization Patients
-- Business Question:
-- What types of healthcare encounters are most common among patients
-- with more than 100 total encounters?

SELECT
    e.ENCOUNTERCLASS,
    COUNT(*) AS TotalEncounters
FROM dbo.encounters AS e
WHERE e.PATIENT IN (
    SELECT PATIENT
    FROM dbo.encounters
    GROUP BY PATIENT
    HAVING COUNT(*) > 100
)
GROUP BY e.ENCOUNTERCLASS
ORDER BY TotalEncounters DESC;


-- Result: Ambulatory = 6,550 | Outpatient = 3,927 | Wellness = 3,161
-- Urgent Care = 1,901 | Inpatient = 791 | Emergency = 543

-- Insight: Among patients with more than 100 total healthcare encounters,
-- ambulatory care was the most common encounter type, followed by outpatient
-- and wellness visits. Emergency encounters were the least common, suggesting
-- that high overall utilization in this group was driven primarily by
-- ambulatory and outpatient care rather than emergency care.