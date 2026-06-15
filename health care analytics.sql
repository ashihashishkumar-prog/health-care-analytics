CREATE DATABASE HealthcareAnalytics;
USE HealthcareAnalytics;
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(50)
);
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT);
    CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
CREATE TABLE Treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    description VARCHAR(255),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);
CREATE TABLE Feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    rating INT,
    comments VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Doctors (doctor_name, specialization) VALUES
('Dr. Meera Nair', 'Cardiologist'),
('Dr. Arjun Reddy', 'Orthopedic'),
('Dr. Sneha Iyer', 'Dermatologist'),
('Dr. Rajesh Sharma', 'Pediatrician');

INSERT INTO Patients (patient_name, gender, age) VALUES
('Ravi Kumar', 'Male', 45),
('Priya Singh', 'Female', 30),
('Anil Mehta', 'Male', 55),
('Sneha Reddy', 'Female', 25),
('Mohammed Ali', 'Male', 60);

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2025-09-01', 'Completed'),
(2, 2, '2025-09-02', 'Completed'),
(3, 1, '2025-09-03', 'Cancelled'),
(4, 3, '2025-09-04', 'Completed'),
(5, 4, '2025-09-05', 'Completed');

INSERT INTO Treatments (appointment_id, description, cost) VALUES
(1, 'ECG & Heart Checkup', 2500.00),
(2, 'Knee Pain Treatment', 4000.00),
(4, 'Skin Allergy Consultation', 1500.00),
(5, 'Child Vaccination', 1200.00);

INSERT INTO Feedback (patient_id, doctor_id, rating, comments) VALUES
(1, 1, 5, 'Excellent treatment.'),
(2, 2, 4, 'Good care, but wait time long.'),
(3, 1, 2, 'Appointment cancelled.'),
(4, 3, 4, 'Helpful advice.'),
(5, 4, 5, 'Very friendly and professional.');

SELECT 
    P.patient_name, 
    D.doctor_name, 
    A.appointment_date, 
    A.status
FROM Appointments A
JOIN Patients P ON A.patient_id = P.patient_id
JOIN Doctors D ON A.doctor_id = D.doctor_id;

SELECT 
    A.appointment_id, 
    P.patient_name, 
    D.doctor_name, 
    A.appointment_date
FROM Appointments A
JOIN Patients P ON A.patient_id = P.patient_id
JOIN Doctors D ON A.doctor_id = D.doctor_id
WHERE A.status = 'Cancelled';

SELECT 
    D.doctor_name, 
    SUM(T.cost) AS total_revenue
FROM Treatments T
JOIN Appointments A ON T.appointment_id = A.appointment_id
JOIN Doctors D ON A.doctor_id = D.doctor_id
GROUP BY D.doctor_name;

SELECT 
    T.description, 
    T.cost, 
    P.patient_name, 
    D.doctor_name
FROM Treatments T
JOIN Appointments A ON T.appointment_id = A.appointment_id
JOIN Patients P ON A.patient_id = P.patient_id
JOIN Doctors D ON A.doctor_id = D.doctor_id
ORDER BY T.cost DESC;

SELECT 
    D.specialization, 
    AVG(T.cost) AS avg_treatment_cost
FROM Treatments T
JOIN Appointments A ON T.appointment_id = A.appointment_id
JOIN Doctors D ON A.doctor_id = D.doctor_id
GROUP BY D.specialization;

SELECT 
    D.doctor_name, 
    COUNT(DISTINCT A.patient_id) AS patients_treated
FROM Appointments A
JOIN Doctors D ON A.doctor_id = D.doctor_id
WHERE A.status = 'Completed'
GROUP BY D.doctor_name;

SELECT 
    D.doctor_name, 
    AVG(F.rating) AS avg_rating
FROM Feedback F
JOIN Doctors D ON F.doctor_id = D.doctor_id
GROUP BY D.doctor_name;

SELECT 
    P.patient_name, 
    D.doctor_name, 
    F.rating, 
    F.comments
FROM Feedback F
JOIN Patients P ON F.patient_id = P.patient_id
JOIN Doctors D ON F.doctor_id = D.doctor_id
WHERE F.rating < 3;

SELECT 
    description, 
    COUNT(*) AS frequency
FROM Treatments
GROUP BY description
ORDER BY frequency DESC;

SELECT 
    D.specialization, 
    COUNT(*) AS appointment_count
FROM Appointments A
JOIN Doctors D ON A.doctor_id = D.doctor_id
WHERE A.status = 'Completed'
GROUP BY D.specialization
ORDER BY appointment_count DESC;
select
d.specialization,
count(*) as appointment_count
from appointments a
join doctors d on a.doctor_id = d.doctor_id
where a.status = 'completed'
group by d.specialization
order by appointment_count asc;

select * from Appointments;
 



