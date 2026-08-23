-- ============================================
-- Healthcare SQL Analysis – Solutions
-- ============================================


-- Q1. Which diagnoses have the highest number of patients?

SELECT 
    diagnosis,
    COUNT(patient_id) AS total_patients
FROM patients
GROUP BY diagnosis
ORDER BY total_patients DESC;


-- Q2. Find the top 5 hospitals with the highest total treatment cost.

SELECT TOP 5
    hospital,
    SUM(treatment_cost) AS total_treatment_cost
FROM patients
GROUP BY hospital
ORDER BY total_treatment_cost DESC;


-- Q3. Calculate the average treatment cost for each insurance provider.

SELECT 
    insurance_provider,
    AVG(treatment_cost) AS average_treatment_cost
FROM patients
GROUP BY insurance_provider
ORDER BY average_treatment_cost DESC;


-- Q4. Find patients whose treatment cost is higher than
-- the overall average treatment cost.

SELECT 
    patient_name,
    diagnosis,
    hospital,
    treatment_cost
FROM patients
WHERE treatment_cost > (
    SELECT AVG(treatment_cost)
    FROM patients
)
ORDER BY treatment_cost DESC;


-- Q5. Rank hospitals based on their total treatment cost.
-- The hospital with the highest total treatment cost receives Rank 1.

SELECT
    hospital,
    SUM(treatment_cost) AS total_treatment_cost,
    RANK() OVER (
        ORDER BY SUM(treatment_cost) DESC
    ) AS hospital_rank
FROM patients
GROUP BY hospital
ORDER BY hospital_rank;
