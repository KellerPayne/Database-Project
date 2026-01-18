-- 1
SELECT * 
FROM Physician 
WHERE LOWER(Specialty) = 'surgery' 
ORDER BY Name;

-- 2
SELECT * 
FROM Physician 
WHERE LOWER(Specialty) LIKE '%medicine%';

-- 3
SELECT * 
FROM Nurse 
WHERE SupervisorID IS NULL;

-- 4
SELECT Name 
FROM Nurse 
WHERE Salary BETWEEN 70000 AND 80000;

-- 5
SELECT MIN(Salary) AS MIN_SALARY, MAX(Salary) AS MAX_SALARY 
FROM Nurse;

-- 6
SELECT AVG(Salary) AS AVG_SALARY 
FROM Nurse;

-- 7
SELECT Name 
FROM Nurse 
WHERE Salary = {
    SELECT MAX(Salary) FROM Nurse
};

-- 8
SELECT * 
FROM Nurse 
WHERE Salary < (
    1.2 * (SELECT AVG(Salary) FROM Nurse)
);

-- 9
SELECT 
DISTINCT N.Name 
FROM Nurse N 
JOIN Bed B ON N.ID = B.NurseID;

-- 10
SELECT SUM(Hours) 
FROM Timecard 
GROUP BY PhysicianID;

-- 11
SELECT Name
FROM Nurse
WHERE ID NOT IN (
    SELECT NurseID
    FROM Bed
    WHERE NurseID IS NOT NULL
);

-- 12
SELECT Name
FROM Nurse
WHERE SupervisorID = (
    SELECT ID
    FROM Nurse
    WHERE Name = 'Chris Summa'
);

-- 13
SELECT P.Name
FROM Physician P
JOIN Timecard T ON P.ID = T.PhysicianID
WHERE LOWER(P.Specialty) = 'dermatology'
GROUP BY P.ID, P.Name
HAVING SUM(T.Hours) > 22;

-- 14
SELECT S.Specialty,
    (SELECT COUNT(*)
    FROM Physician P
    WHERE P.Specialty = S.Specialty) AS NUM_PHYSICIANS,
    (Select SUM(T.Hours)
    FROM Timecard T
    JOIN Physician P2 ON T.PhysicianID = P2.ID
    WHERE P2.Specialty = S.Specialty) AS TOTAL_HOURS
FROM (
    SELECT DISTINCT Specialty
    FROM Physician
) S
ORDER BY S.Specialty;

-- 15
SELECT Name
FROM Nurse
WHERE SupervisorID IN (
    SELECT ID
    FROM Nurse
    WHERE ID = 'N01'
);

-- 16
SELECT S.Specialty,
    (SELECT COUNT(*)
    FROM Patient Pt
    Join Physician P2 ON PT.PhysicianID = P2.ID
    WHERE P2.Specialty = S.Specialty) AS TOTAL_PATIENTS
FROM (
    SELECT DISTINCT Specialty
    FROM Physician
) S
ORDER BY S.Specialty;

-- 17
SELECT Pa.Name
FROM Patient Pa
JOIN Bed B ON Pa.PatientNumber = B.PatientNumber
WHERE B.NurseID IN (
    SELECT ID
    FROM Nurse
    WHERE Salary = (SELECT MIN(Salary) FROM Nurse)
);

-- 18
SELECT AVG(AGE) AS AVG_AGE
FROM Patient, Bed
WHERE Patient.PatientNumber = Bed.PatientNumber;

-- 19
SELECT *
FROM Bed
WHERE REGEXP_LIKE(RoomNumber, '[13579]$');