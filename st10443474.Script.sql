-- Q3.1: Patient table
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    PatientSurname VARCHAR(50),
    PatientDOB DATE
);

-- Q3.2:Doctor table
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(50),
    DoctorSurname VARCHAR(50)
);

-- Q3.3: Appointment table
CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    AppointmentTime TIME,
    AppointmentDuration INT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

-- Q3.4: Patient table
INSERT INTO Patient (PatientID, PatientName, PatientSurname, PatientDOB)
VALUES 
(1, 'Debbie', 'Theart', '1980-03-17'),
(2, 'Thomas', 'Duncan', '1976-08-12');

-- Insert data into Doctor table
INSERT INTO Doctor (DoctorID, DoctorName, DoctorSurname)
VALUES
(1, 'Zintle', 'Nukani'),
(2, 'Ravi', 'Maharaj');

-- Insert data into Appointment table
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, AppointmentDuration, DoctorID, PatientID)
VALUES
(1, '2025-01-15', '09:00:00', 15, 2, 1),
(2, '2025-01-18', '15:00:00', 30, 2, 2),
(3, '2025-01-20', '10:00:00', 15, 1, 1),
(4, '2025-01-21', '11:00:00', 15, 2, 1);

-- Q3.5: Display appointments between 2025-01-16 and 2025-01-20 (inclusive)
SELECT *
FROM Appointment
WHERE AppointmentDate BETWEEN '2025-01-16' AND '2025-01-20';

-- Q3.6: patient names with total number of appointments, sorted descending
SELECT 
    p.PatientName,
    p.PatientSurname,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Patient p
JOIN Appointment a ON p.PatientID = a.PatientID
GROUP BY p.PatientID, p.PatientName, p.PatientSurname
ORDER BY TotalAppointments DESC;

-- Q3.7: view for patients who have appointments with DoctorID 2
CREATE VIEW PatientsWithDoctor2 AS
SELECT DISTINCT 
    p.PatientName,
    p.PatientSurname
FROM Patient p
JOIN Appointment a ON p.PatientID = a.PatientID
WHERE a.DoctorID = 2
ORDER BY p.PatientSurname ASC;
