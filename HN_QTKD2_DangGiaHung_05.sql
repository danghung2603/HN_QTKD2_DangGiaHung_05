-- phần 1: thiết kế và khởi tạo CSDL--

create database ClinicDB ;
use ClinicDB;
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);

CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50),
    salary DECIMAL(10,2)
);

CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    diagnosis VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

insert into patients(patients_id, patients_name, age, gender, phone)
values
('Nguyen Van An', 25, 'Nam', '0901111111'),
('Tran Thi Binh', 30, 'Nu', '0902222222'),
('Le Van Cuong', 45, 'Nam', '0903333333'),
('Pham Thi Dung', 28, 'Nu', '0904444444'),
('Hoang Van Em', 60, 'Nam', '0905555555'),
('Do Thi Hoa', 55, 'Nu', '0906666666'),
('Vu Van Giang', 18, 'Nam', '0907777777'),
('Bui Thi Hang', 22, 'Nu', '0908888888'),
('Ngo Van Hung', 35, 'Nam', '0909999999'),
('Trinh Thi Khoi', 40, 'Nu', '0910000000');

insert into doctors(doctor_id, doctor_name, specialization, salary)
values
('Dr. Le Minh', 'Noi khoa', 20000000),
('Dr. Pham Huong', 'Nhi khoa', 18000000),
('Dr. Tran Duc', 'Ngoai khoa', 25000000),
('Dr. Nguyen Lan', 'Da lieu', 15000000),
('Dr. Hoang Tuan', 'Tim mach', 30000000),
('Dr. Vu Mai', 'Than kinh', 28000000),
('Dr. Do Hung', 'Noi khoa', 19000000),
('Dr. Bui Thao', 'Nhi khoa', 17000000),
('Dr. Ngo Kien', 'Rang Ham Mat', 22000000),
('Dr. Trinh Ly', 'Mat', 16000000);

insert into appointments(appointment_id, patient_id, doctor_id, appointment_date, diagnosis)
values
(1, 1, '2024-01-10 08:30:00', 'Dau da day'),
(2, 2, '2024-01-11 09:00:00', 'Sot virus'),
(3, 3, '2024-01-12 10:15:00', 'Gay xuong tay'),
(4, 4, '2024-01-13 14:00:00', 'Di ung da'),
(5, 5, '2024-01-14 15:30:00', 'Tang huyet ap'),
(6, 6, '2024-01-15 08:00:00', 'Dau dau man tinh'),
(7, 7, '2024-01-16 11:00:00', 'Viem hong'),
(8, 8, '2024-01-17 13:45:00', 'Ho khan'),
(9, 9, '2024-01-18 16:00:00', 'Sau rang'),
(10, 10, '2023-12-20 09:30:00', 'Can thi');

-- phần 2: thao tác dữ liệu DML--
-- câu 3--
UPDATE Doctors
SET specialization = 'Noi tiet'
WHERE doctor_name = 'Dr. Le Minh';

UPDATE Appointments
SET diagnosis = 'Viem loet da day'
WHERE patient_id = 1;

-- câu 4--
DELETE FROM Appointments
WHERE YEAR(appointment_date) = 2023;

DELETE FROM Doctors
WHERE doctor_name = 'Dr. Trinh Ly';

-- phần 3: truy vấn dữ liệu--
-- câu 5--
SELECT * FROM Doctors
WHERE specialization = 'Noi khoa';

SELECT * FROM Patients
WHERE gender = 'Nam' AND age > 30;

SELECT * FROM Doctors
WHERE doctor_name LIKE '%Hung%';

SELECT * FROM Patients
ORDER BY age DESC;

SELECT * FROM Appointments
ORDER BY appointment_date DESC
LIMIT 3;

-- câu 6--

select patient_name, doctor_name, a.appointment_date, a.diagnosis
from Appointments a
join Patients p ON a.patient_id = p.patient_id
join Doctors d ON a.doctor_id = d.doctor_id;

select p.patient_name, d.specialization
from Appointments a
join Patients p ON a.patient_id = p.patient_id
join Doctors d ON a.doctor_id = d.doctor_id;

select d.doctor_name, a.diagnosis
from Appointments a
join Doctors d ON a.doctor_id = d.doctor_id
where month(a.appointment_date) = 1 AND YEAR(a.appointment_date) = 2024;

SELECT DISTINCT p.patient_id, p.patient_name, p.age, p.gender
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE d.specialization = 'Nhi khoa';

-- câu 7--
SELECT specialization, COUNT(*) AS so_luong_bac_si
FROM Doctors
GROUP BY specialization;

SELECT AVG(salary) AS salary_trung_binh
FROM Doctors;

SELECT specialization
FROM Doctors
GROUP BY specialization
HAVING COUNT(*) >= 2;

-- câu 8--
SELECT doctor_name, salary
FROM Doctors
WHERE salary = (SELECT MAX(salary) FROM Doctors);
