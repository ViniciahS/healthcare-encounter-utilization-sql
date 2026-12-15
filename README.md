# Healthcare Encounter Utilization Analysis | SQL Server

## Project Overview

This project analyzes healthcare encounter data using SQL Server to explore patient demographics, healthcare utilization patterns, and high-utilization patient populations.

The analysis was designed around business-focused questions that demonstrate how SQL can be used to transform healthcare data into actionable insights. The project includes 12 SQL queries progressing from foundational demographic analysis to joins, filtering, aggregation, high-utilization patient identification, and subqueries.

## Objectives

- Analyze the demographic composition of the patient population
- Identify the most common healthcare encounter types
- Examine emergency, inpatient, and outpatient utilization patterns
- Identify patients with unusually high encounter volumes
- Compare healthcare utilization across demographic groups
- Explore encounter patterns among high-utilization patients

## Dataset

The analysis uses synthetic healthcare data containing patient demographic information and healthcare encounter records.

Two primary tables were used:

- **patients** — Patient demographic information including gender and race
- **encounters** — Healthcare encounters including patient identifiers and encounter classifications

The dataset contains:

- **1,171 patient records**
- **53,346 healthcare encounters**

Because the data is synthetic, this project is intended for portfolio and educational analysis rather than clinical decision-making.

## Tools & SQL Skills

**Tool:** Microsoft SQL Server / SQL Server Management Studio (SSMS)

SQL techniques demonstrated include:

- SELECT statements
- Aggregate functions (`COUNT`)
- `GROUP BY`
- `WHERE`
- `HAVING`
- `ORDER BY`
- `INNER JOIN`
- Table aliases
- `COUNT(DISTINCT)`
- Subqueries
- Filtering and aggregation
- Business-question-driven analysis

## Business Questions

The SQL analysis addresses the following questions:

1. How many total patients are in the dataset?
2. How are patients distributed by gender?
3. How are patients distributed across racial groups?
4. How are patients distributed by race and gender?
5. What are the most common types of healthcare encounters?
6. Which patients have the highest number of healthcare encounters?
7. Which patients had more than 100 healthcare encounters?
8. Which gender has the highest number of emergency encounters?
9. Which racial groups had the highest number of outpatient encounters?
10. How are inpatient encounters distributed by gender?
11. What is the average number of healthcare encounters per patient by gender?
12. What types of healthcare encounters are most common among patients with more than 100 total encounters?

## Key Findings

- The dataset contains **1,171 patients** and **53,346 healthcare encounters**.
- The patient population is relatively balanced by gender, with **609 female** and **562 male** patients.
- Wellness (**19,106**) and ambulatory (**18,936**) encounters were the most common encounter types.
- **75 patients** recorded more than 100 healthcare encounters, identifying a relatively small high-utilization population.
- Emergency utilization was nearly evenly distributed between female (**1,049**) and male (**1,041**) patients.
- Female patients accounted for more inpatient encounters (**1,033**) than male patients (**805**).
- Despite having fewer patients overall, male patients averaged approximately **47 encounters per patient**, compared with approximately **44 encounters per female patient**.
- Among high-utilization patients, ambulatory encounters were the most common (**6,550**), followed by outpatient (**3,927**) and wellness (**3,161**) encounters.
- Raw encounter counts across racial groups should be interpreted in the context of the underlying patient population because racial groups are not equally represented in the dataset.

## Example SQL Query

The following query identifies encounter patterns among patients with more than 100 healthcare encounters:

```sql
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
```

## Healthcare Encounter Utilization Dashboard

An Excel dashboard was developed to visualize encounter volumes, summarize key performance indicators (KPIs), and communicate actionable healthcare utilization insights.

![Healthcare Encounter Utilization Dashboard](Healthcare_Encounter_Dashboard.png)

### Key Performance Indicators

- **Total Encounters:** 53,346
- **Highest-Volume Encounter Type:** Wellness
- **Top Two Encounter Types' Share:** 71.3%

### Key Findings

- Wellness encounters represented the highest volume, with 19,106 encounters.
- Ambulatory encounters followed closely, with 18,936 encounters.
- Wellness and ambulatory encounters collectively accounted for 71.3% of total utilization.
- These findings can support staffing decisions, resource allocation, and operational capacity planning.

### Excel Skills Demonstrated

- KPI development
- SUM, MAX, INDEX, MATCH, and LARGE functions
- Data visualization
- Dashboard design
- Business insight development

### Download Dashboard

[View Excel Dashboard](Healthcare_Encounter_Utilization_Dashboard.xlsx)
