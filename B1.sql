CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Age INT,
    RoomNumber VARCHAR(10),
    HIV_Status VARCHAR(20),
    Mental_Health_History TEXT
);

INSERT INTO Patients
VALUES
(1, 'Nguyen Van A', 25, 'A101', 'Positive', 'Depression'),
(2, 'Tran Thi B', 30, 'B202', 'Negative', 'None'),
(3, 'Le Van C', 40, 'C303', 'Positive', 'Anxiety');

SELECT * FROM Patients;

CREATE VIEW Reception_View AS
SELECT
    PatientID,
    FullName,
    Age,
    RoomNumber
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

SELECT * FROM Reception_View;

UPDATE Reception_View
SET Age = 35
WHERE PatientID = 1;

SELECT * FROM Reception_View;

UPDATE Reception_View
SET Age = -5
WHERE PatientID = 1;

SELECT * FROM Patients;

DROP VIEW Reception_View;