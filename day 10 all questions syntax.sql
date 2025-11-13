-- Practice Questions:
-- Categorise patients as 'High', 'Medium', or 'Low' satisfaction based on their scores.
use hospital;
SELECT *,
	CASE WHEN satisfaction >= 80 THEN 'High' 
	WHEN satisfaction >= 65 THEN 'Medium' 
	ELSE 'Low'
	END AS satisfaction_category
FROM patients;
-- Label staff roles as 'Medical' or 'Support' based on role type.
SELECT role FROM staff group by role;
SELECT *,
CASE
	WHEN role = 'nurse' THEN 'Medical' 
	WHEN role = 'doctor' THEN 'Medical'
	ELSE 'Support'
	END	AS role_Cat
FROM staff ;
-- Create age groups for patients (0-18, 19-40, 41-65, 65+).
SELECT *,
CASE
	WHEN age BETWEEN 0 AND 18 THEN 'minor'
	WHEN age BETWEEN 19 AND 40 THEN 'major'
	WHEN age BETWEEN 41 AND 65 THEN 'Adult'
	ELSE 'Seniors'
	END AS age_group
FROM patients;


-- Daily Challenge:
-- Question: Create a service performance report showing service name, total patients admitted, 
-- and a performance category based on the following:
-- 'Excellent' if avg satisfaction >= 85, 'Good' if >= 75, 'Fair' if >= 65, otherwise 'Needs Improvement'.
-- Order by average satisfaction descending.
SELECT * FROM services_weekly ;
SELECT   service ,SUM(patients_admitted) AS total_Patient_admitts,
CASE 
	WHEN AVG(patient_satisfaction) >=85 THEN 'Excellent' 
	WHEN AVG(patient_satisfaction) >= 75 THEN 'Good' 
	WHEN AVG(patient_satisfaction) >= 65 THEN 'Fair' 
	ELSE 'Need Improvement' 
	END AS performance_category
FROM services_weekly GROUP BY service Order by AVG(patient_satisfaction) DESC;

