--Which age group has the highest number of skin cancer diagnoses?
SELECT 
     CASE
	 WHEN t1.age < 18 THEN '0-17'
	 WHEN t1.age BETWEEN 18 AND 39 THEN '18-39'
	 WHEN t1.age BETWEEN 40 AND 59 THEN '40-59'
	 ELSE '60+'
 END AS age_group,
 COUNT (*) number_of_diagnosis
FROM table1 as t1
LEFT JOIN table2 as t2
     ON t1.patient_id = t2.patient_id
WHERE t2.diagnostic IN ('SCC','BCC','MEL')
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--Q2 What is the distribution of diagnoses between male and female patients?
SELECT 
t1.gender,
COUNT(*) AS total_diagnosis
FROM table1 as t1
JOIN table2 as t2
ON t1.patient_id = t2.patient_id
GROUP BY 1
ORDER BY 2;

--Q3 Which body regions record the highest number of patients with malignant diagnoses?
SELECT t2.region,
COUNT(*) as total_malignant_patient
FROM table2 AS t2
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--Q4 How many patients have a previous history of skin cancer

SELECT 
 COUNT(patient_id) AS total_patient_with_skin_cancer_history
 FROM table1 AS t1;

--Task 2: Lesion Growth & Diagnosis Analysis 
--Q1 Which diagnosis category appears most frequently?
SELECT t2.diagnostic,COUNT(*) AS diagnostic_count
FROM table2 AS t2
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--Q2 How many lesions were reported as growing over time?
SELECT t2.grew,COUNT(*) AS total_growing_lesion
FROM table2 as t2
GROUP BY 1
ORDER BY 2 ASC
LIMIT 1;

--Q3 Which symptoms are most commonly associated with lesions?
SELECT t2.itch,t2.bleed,t2.hurt,
COUNT(*) symptoms_count
FROM table2 AS t2
GROUP BY 1,2,3
ORDER BY 4 DESC
LIMIT 1;
--Q4 How many lesions were biopsied before diagnosis confirmation?
SELECT t2.biopsed, COUNT(*) total_biopsed_before_diagnosis_confirmation
FROM table2 AS t2
GROUP BY 1
ORDER BY 2 ASC
LIMIT 1;

--Q5 Which diagnosis type has the highest average lesion diameter?

SELECT 
      t2.diagnostic,
	  COUNT(*) AS average_lesioon_diameter
FROM table2 t2
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

Task 3: Environmental Healthcare Analysis 

--1. Which body region has the highest number of diagnosed cases?
SELECT 
	  t2.region,
	  COUNT(*) AS total_diagnosed_cases
FROM table2 AS t2
Group by 1
ORDER BY 2 DESC
LIMIT 1

--2. How many patients lack access to piped water?
SELECT 
      t1.has_piped_water,
	  COUNT(*) AS total_patient_with_access_piped_water
FROM table1 t1
GROUP BY 1
ORDER BY 2 
LIMIT 1;

--3. How many patients do not have access to sewage systems?
SELECT
      t1.has_sewage_system,
	  COUNT(*) AS total_patient_with_no_sewage_system
FROM table1 t1
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--4. Which body regions report the highest number of biopsied lesions?
SELECT 
      t2.region,
	  COUNT(*) as total_biopsed_lesion
FROM table2 t2
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

--5. Is there a relationship between poor sanitation access and severe diagnosis outcomes
SELECT
      t1.has_piped_water,
	  t1.has_sewage_system,
	  t1.pesticide,
	  t2.diagnostic,
	  COUNT(*) AS severe_diagnoses
FROM table1 t1
LEFT JOIN table2 t2
         ON t1.patient_id = t2.patient_id
GROUP BY 1,2,3,4
ORDER BY 5 DESC;

Task 4: Lifestyle & Behavioral Risk Analysis 

--1. How many patients are smokers?
SELECT
      t1.smoke,
	  COUNT(*) AS total_smokers
FROM table1 t1
WHERE t1.smoke = 'TRUE'
GROUP BY 1;


--2. How many patients consume alcohol regularly?
SELECT
	  t1.drink,
	  COUNT(*) AS regular_alcohol_consumers
FROM table1 t1
WHERE t1.drink = 'TRUE'
GROUP BY 1;

--3. Which diagnosis types are most common among smokers?
SELECT 
      t2.diagnostic,
	  COUNT(*)AS diagnosis_type
FROM table2 t2
JOIN table1 t1
    ON t2.patient_id = t1.patient_id
WHERE t1.smoke = 'TRUE'	
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;


--5. Are patients who both smoke and drink more likely to develop malignant conditions?
SELECT
      CASE
          WHEN t1.smoke = 'YES' AND t1.drink = 'YES'
              THEN 'smoke and drink'
          ELSE 'both does not smoke and drink' 
      END AS livestyle_and_behavioural_group,
	   COUNT 
	        (CASE
                WHEN t2.diagnostic IN ('BCC', 'SCC', 'MEL')
                 THEN t2.patient_id
          END) AS malignant_patients 
FROM table1 t1
LEFT JOIN table2 t2
     ON t1.patient_id = t2.patient_id
GROUP BY 1;
	 
--6. Which lifestyle factor has the strongest relationship with severe diagnosis outcomes?
SELECT
    CASE
        WHEN t1.drink= 'Yes' THEN 'Alcohol drinkers'
        ELSE 'Non-alcohol drinkers'
    END AS lifestyle_and_behavioural_group,
COUNT
	 (DISTINCT t1.patient_id) AS total_patients,
COUNT
	(DISTINCT CASE
        WHEN t2.diagnostic IN ('BCC', 'SCC', 'MEL')
        THEN t1.patient_id
    END) AS severe_diagnosis_outcomes
FROM table1 AS t1
LEFT JOIN table2 AS t2
    ON t1.patient_id = t2.patient_id
GROUP BY 1
ORDER BY 2;

 