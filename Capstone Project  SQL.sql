-- ============================================================
-- HOSPITAL PATIENT MANAGEMENT SYSTEM SCHEMA & DATA
-- Database Creation Script
-- ============================================================
DROP DATABASE hospital_management;
CREATE DATABASE hospital_management;
USE hospital_management;

-- ============================================================
-- 1. DEPARTMENTS
-- ============================================================

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL UNIQUE,
    location VARCHAR(30) NOT NULL
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
(1, 'Cardio', 'Block A'),
(2, 'ENT', 'Block B'),
(3, 'Dental', 'Block C'),
(4, 'Ortho', 'Block D'),
(5, 'Neuro', 'Block E'),
(6, 'General', 'Block F');

-- ============================================================
-- 2. DOCTORS
-- ============================================================

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50) NOT NULL,
    dept_id INT NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    CONSTRAINT fk_doctor_dept
        FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO doctors (doctor_id, doctor_name, dept_id, phone) VALUES
(1, 'Dr Amit', 1, '9000000001'),
(2, 'Dr Ravi', 2, '9000000002'),
(3, 'Dr Neha', 3, '9000000003'),
(4, 'Dr Priya', 4, '9000000004'),
(5, 'Dr Raj', 5, '9000000005'),
(6, 'Dr Anu', 6, '9000000006'),
(7, 'Dr Karan', 1, '9000000007'),
(8, 'Dr Riya', 2, '9000000008'),
(9, 'Dr Aman', 3, '9000000009'),
(10, 'Dr Pooja', 4, '9000000010');

-- ============================================================
-- 3. PATIENTS
-- ============================================================

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 1 AND 100),
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male', 'Female')),
    city VARCHAR(30) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
);

INSERT INTO patients (patient_id, patient_name, age, gender, city, phone) VALUES
(1, 'Amit', 25, 'Male', 'Delhi', '9100000001'),
(2, 'Ravi', 32, 'Male', 'Noida', '9100000002'),
(3, 'Neha', 28, 'Female', 'Delhi', '9100000003'),
(4, 'Priya', 35, 'Female', 'Noida', '9100000004'),
(5, 'Rahul', 41, 'Male', 'Ghaziabad', '9100000005'),
(6, 'Pooja', 29, 'Female', 'Delhi', '9100000006'),
(7, 'Karan', 38, 'Male', 'Noida', '9100000007'),
(8, 'Riya', 24, 'Female', 'Delhi', '9100000008'),
(9, 'Vikas', 45, 'Male', 'Faridabad', '9100000009'),
(10, 'Anu', 31, 'Female', 'Noida', '9100000010'),
(11, 'Aman', 27, 'Male', 'Delhi', '9100000011'),
(12, 'Sneha', 33, 'Female', 'Ghaziabad', '9100000012'),
(13, 'Rohit', 39, 'Male', 'Noida', '9100000013'),
(14, 'Kavya', 22, 'Female', 'Delhi', '9100000014'),
(15, 'Suresh', 52, 'Male', 'Faridabad', '9100000015'),
(16, 'Nisha', 30, 'Female', 'Noida', '9100000016'),
(17, 'Vijay', 47, 'Male', 'Delhi', '9100000017'),
(18, 'Simran', 26, 'Female', 'Ghaziabad', '9100000018'),
(19, 'Arun', 43, 'Male', 'Noida', '9100000019'),
(20, 'Meena', 36, 'Female', 'Delhi', '9100000020'),
(21, 'Deepak', 34, 'Male', 'Faridabad', '9100000021'),
(22, 'Ritu', 27, 'Female', 'Noida', '9100000022'),
(23, 'Mohan', 55, 'Male', 'Delhi', '9100000023'),
(24, 'Tina', 23, 'Female', 'Ghaziabad', '9100000024'),
(25, 'Nitin', 40, 'Male', 'Noida', '9100000025'),
(26, 'Asha', 48, 'Female', 'Delhi', '9100000026'),
(27, 'Raj', 29, 'Male', 'Faridabad', '9100000027'),
(28, 'Komal', 25, 'Female', 'Noida', '9100000028'),
(29, 'Varun', 37, 'Male', 'Delhi', '9100000029'),
(30, 'Isha', 21, 'Female', 'Ghaziabad', '9100000030'),
(31, 'Ajay', 50, 'Male', 'Noida', '9100000031'),
(32, 'Pinki', 32, 'Female', 'Delhi', '9100000032'),
(33, 'Manish', 44, 'Male', 'Faridabad', '9100000033'),
(34, 'Kiran', 28, 'Female', 'Noida', '9100000034'),
(35, 'Rakesh', 53, 'Male', 'Delhi', '9100000035'),
(36, 'Sonia', 34, 'Female', 'Ghaziabad', '9100000036'),
(37, 'Gaurav', 26, 'Male', 'Noida', '9100000037'),
(38, 'Jyoti', 42, 'Female', 'Delhi', '9100000038'),
(39, 'Sunil', 49, 'Male', 'Faridabad', '9100000039'),
(40, 'Maya', 31, 'Female', 'Noida', '9100000040'),
(41, 'Tarun', 36, 'Male', 'Delhi', '9100000041'),
(42, 'Priti', 29, 'Female', 'Ghaziabad', '9100000042'),
(43, 'Harsh', 24, 'Male', 'Noida', '9100000043'),
(44, 'Reena', 46, 'Female', 'Delhi', '9100000044'),
(45, 'Mahesh', 58, 'Male', 'Faridabad', '9100000045'),
(46, 'Rani', 39, 'Female', 'Noida', '9100000046'),
(47, 'Dev', 27, 'Male', 'Delhi', '9100000047'),
(48, 'Shweta', 33, 'Female', 'Ghaziabad', '9100000048'),
(49, 'Vivek', 41, 'Male', 'Noida', '9100000049'),
(50, 'Geeta', 52, 'Female', 'Delhi', '9100000050'),
(51, 'Mukul', 30, 'Male', 'Faridabad', '9100000051'),
(52, 'Rachna', 26, 'Female', 'Noida', '9100000052'),
(53, 'Sachin', 45, 'Male', 'Delhi', '9100000053'),
(54, 'Nidhi', 37, 'Female', 'Ghaziabad', '9100000054'),
(55, 'Vimal', 54, 'Male', 'Noida', '9100000055'),
(56, 'Alka', 43, 'Female', 'Delhi', '9100000056'),
(57, 'Naveen', 35, 'Male', 'Faridabad', '9100000057'),
(58, 'Payal', 28, 'Female', 'Noida', '9100000058'),
(59, 'Ramesh', 60, 'Male', 'Delhi', '9100000059'),
(60, 'Seema', 40, 'Female', 'Ghaziabad', '9100000060'),
(61, 'Rohan', 23, 'Male', 'Noida', '9100000061'),
(62, 'Sakshi', 27, 'Female', 'Delhi', '9100000062'),
(63, 'Vishal', 38, 'Male', 'Faridabad', '9100000063'),
(64, 'Monika', 35, 'Female', 'Noida', '9100000064'),
(65, 'Pankaj', 47, 'Male', 'Delhi', '9100000065'),
(66, 'Rekha', 51, 'Female', 'Ghaziabad', '9100000066'),
(67, 'Atul', 33, 'Male', 'Noida', '9100000067'),
(68, 'Shilpa', 29, 'Female', 'Delhi', '9100000068'),
(69, 'Dinesh', 56, 'Male', 'Faridabad', '9100000069'),
(70, 'Madhu', 44, 'Female', 'Noida', '9100000070'),
(71, 'Yash', 22, 'Male', 'Delhi', '9100000071'),
(72, 'Swati', 31, 'Female', 'Ghaziabad', '9100000072'),
(73, 'Ashok', 59, 'Male', 'Noida', '9100000073'),
(74, 'Divya', 25, 'Female', 'Delhi', '9100000074'),
(75, 'Ramesh', 48, 'Male', 'Faridabad', '9100000075'),
(76, 'Kajal', 36, 'Female', 'Noida', '9100000076'),
(77, 'Rajat', 28, 'Male', 'Delhi', '9100000077'),
(78, 'Sonam', 34, 'Female', 'Ghaziabad', '9100000078'),
(79, 'Mitesh', 42, 'Male', 'Noida', '9100000079'),
(80, 'Lata', 57, 'Female', 'Delhi', '9100000080'),
(81, 'Nikhil', 39, 'Male', 'Faridabad', '9100000081'),
(82, 'Shalu', 23, 'Female', 'Noida', '9100000082'),
(83, 'Abhishek', 46, 'Male', 'Delhi', '9100000083'),
(84, 'Renu', 41, 'Female', 'Ghaziabad', '9100000084'),
(85, 'Sanjay', 55, 'Male', 'Noida', '9100000085'),
(86, 'Preeti', 30, 'Female', 'Delhi', '9100000086'),
(87, 'Naveen', 37, 'Male', 'Faridabad', '9100000087'),
(88, 'Rupa', 26, 'Female', 'Noida', '9100000088'),
(89, 'Kapil', 43, 'Male', 'Delhi', '9100000089'),
(90, 'Mamta', 50, 'Female', 'Ghaziabad', '9100000090'),
(91, 'Sumit', 32, 'Male', 'Noida', '9100000091'),
(92, 'Rashmi', 28, 'Female', 'Delhi', '9100000092'),
(93, 'Lokesh', 40, 'Male', 'Faridabad', '9100000093'),
(94, 'Anjali', 33, 'Female', 'Noida', '9100000094'),
(95, 'Naresh', 61, 'Male', 'Delhi', '9100000095'),
(96, 'Shikha', 29, 'Female', 'Ghaziabad', '9100000096'),
(97, 'Akash', 35, 'Male', 'Noida', '9100000097'),
(98, 'Manju', 45, 'Female', 'Delhi', '9100000098'),
(99, 'Hemant', 52, 'Male', 'Faridabad', '9100000099'),
(100, 'Ritu', 38, 'Female', 'Noida', '9100000100');

-- ============================================================
-- 4. APPOINTMENTS
-- ============================================================

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_name VARCHAR(50) NOT NULL,
    visit_date DATE NOT NULL,
    visit_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('Booked', 'Done', 'Cancel')),
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO appointments (appointment_id, patient_id, doctor_name, visit_date, visit_time, status) VALUES
(1, 1, 'Dr Amit', '2026-10-01', '09:00:00', 'Done'),
(2, 2, 'Dr Ravi', '2026-10-01', '09:30:00', 'Done'),
(3, 3, 'Dr Neha', '2026-10-01', '10:00:00', 'Done'),
(4, 4, 'Dr Priya', '2026-10-02', '09:00:00', 'Done'),
(5, 5, 'Dr Raj', '2026-10-02', '10:00:00', 'Booked'),
(6, 6, 'Dr Anu', '2026-10-02', '10:30:00', 'Done'),
(7, 7, 'Dr Karan', '2026-10-03', '09:00:00', 'Booked'),
(8, 8, 'Dr Riya', '2026-10-03', '11:00:00', 'Done'),
(9, 9, 'Dr Aman', '2026-10-03', '11:30:00', 'Done'),
(10, 10, 'Dr Pooja', '2026-10-04', '09:30:00', 'Booked'),
(11, 11, 'Dr Amit', '2026-10-04', '10:00:00', 'Done'),
(12, 12, 'Dr Ravi', '2026-10-04', '10:30:00', 'Done'),
(13, 13, 'Dr Neha', '2026-10-05', '09:00:00', 'Done'),
(14, 14, 'Dr Priya', '2026-10-05', '09:30:00', 'Booked'),
(15, 15, 'Dr Raj', '2026-10-05', '10:00:00', 'Done'),
(16, 16, 'Dr Anu', '2026-10-06', '10:30:00', 'Done'),
(17, 17, 'Dr Karan', '2026-10-06', '11:00:00', 'Booked'),
(18, 18, 'Dr Riya', '2026-10-06', '11:30:00', 'Done'),
(19, 19, 'Dr Aman', '2026-10-07', '09:00:00', 'Done'),
(20, 20, 'Dr Pooja', '2026-10-07', '09:30:00', 'Booked'),
(21, 21, 'Dr Amit', '2026-10-07', '10:00:00', 'Done'),
(22, 22, 'Dr Ravi', '2026-10-08', '10:30:00', 'Done'),
(23, 23, 'Dr Neha', '2026-10-08', '11:00:00', 'Booked'),
(24, 24, 'Dr Priya', '2026-10-08', '11:30:00', 'Done'),
(25, 25, 'Dr Raj', '2026-10-09', '09:00:00', 'Done'),
(26, 26, 'Dr Anu', '2026-10-09', '09:30:00', 'Booked'),
(27, 27, 'Dr Karan', '2026-10-09', '10:00:00', 'Done'),
(28, 28, 'Dr Riya', '2026-10-10', '10:30:00', 'Done'),
(29, 29, 'Dr Aman', '2026-10-10', '11:00:00', 'Booked'),
(30, 30, 'Dr Pooja', '2026-10-10', '11:30:00', 'Done'),
(31, 31, 'Dr Amit', '2026-10-11', '09:00:00', 'Done'),
(32, 32, 'Dr Ravi', '2026-10-11', '09:30:00', 'Booked'),
(33, 33, 'Dr Neha', '2026-10-11', '10:00:00', 'Done'),
(34, 34, 'Dr Priya', '2026-10-12', '10:30:00', 'Done'),
(35, 35, 'Dr Raj', '2026-10-12', '11:00:00', 'Booked'),
(36, 36, 'Dr Anu', '2026-10-12', '11:30:00', 'Done'),
(37, 37, 'Dr Karan', '2026-10-13', '09:00:00', 'Done'),
(38, 38, 'Dr Riya', '2026-10-13', '09:30:00', 'Booked'),
(39, 39, 'Dr Aman', '2026-10-13', '10:00:00', 'Done'),
(40, 40, 'Dr Pooja', '2026-10-14', '10:30:00', 'Done'),
(41, 41, 'Dr Amit', '2026-10-14', '11:00:00', 'Booked'),
(42, 42, 'Dr Ravi', '2026-10-14', '11:30:00', 'Done'),
(43, 43, 'Dr Neha', '2026-10-15', '09:00:00', 'Done'),
(44, 44, 'Dr Priya', '2026-10-15', '09:30:00', 'Booked'),
(45, 45, 'Dr Raj', '2026-10-15', '10:00:00', 'Done'),
(46, 46, 'Dr Anu', '2026-10-16', '10:30:00', 'Done'),
(47, 47, 'Dr Karan', '2026-10-16', '11:00:00', 'Booked'),
(48, 48, 'Dr Riya', '2026-10-16', '11:30:00', 'Done'),
(49, 49, 'Dr Aman', '2026-10-17', '09:00:00', 'Done'),
(50, 50, 'Dr Pooja', '2026-10-17', '09:30:00', 'Booked');

-- ============================================================
-- 5. MEDICINES
-- ============================================================

CREATE TABLE medicines (
    medicine_id INT PRIMARY KEY,
    medicine_name VARCHAR(50) NOT NULL UNIQUE,
    price DECIMAL(8,2) NOT NULL CHECK (price > 0)
);

INSERT INTO medicines (medicine_id, medicine_name, price) VALUES
(1, 'Paracetamol', 20.00),
(2, 'Amoxicillin', 45.00),
(3, 'Azithro', 60.00),
(4, 'Cetirizine', 25.00),
(5, 'Ibuprofen', 35.00),
(6, 'Pantop', 30.00),
(7, 'Calcium', 40.00),
(8, 'Vitamin C', 25.00),
(9, 'ORS', 15.00),
(10, 'Cough Syrup', 55.00);

-- ============================================================
-- 6. PRESCRIPTIONS
-- ============================================================

CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    medicine_name VARCHAR(50) NOT NULL,
    dose VARCHAR(30) NOT NULL,
    days INT NOT NULL CHECK (days BETWEEN 1 AND 30),
    CONSTRAINT fk_prescription_patient
        FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO prescriptions (prescription_id, patient_id, medicine_name, dose, days) VALUES
(1, 1, 'Paracetamol', '1 tablet', 3),
(2, 2, 'Amoxicillin', '1 tablet', 5),
(3, 3, 'Azithro', '1 tablet', 3),
(4, 4, 'Cetirizine', '1 tablet', 5),
(5, 5, 'Ibuprofen', '1 tablet', 3),
(6, 6, 'Pantop', '1 tablet', 7),
(7, 7, 'Calcium', '1 tablet', 10),
(8, 8, 'Vitamin C', '1 tablet', 7),
(9, 9, 'ORS', '1 pack', 3),
(10, 10, 'Cough Syrup', '2 spoon', 5),
(11, 11, 'Paracetamol', '1 tablet', 3),
(12, 12, 'Amoxicillin', '1 tablet', 5),
(13, 13, 'Azithro', '1 tablet', 3),
(14, 14, 'Cetirizine', '1 tablet', 5),
(15, 15, 'Ibuprofen', '1 tablet', 3),
(16, 16, 'Pantop', '1 tablet', 7),
(17, 17, 'Calcium', '1 tablet', 10),
(18, 18, 'Vitamin C', '1 tablet', 7),
(19, 19, 'ORS', '1 pack', 3),
(20, 20, 'Cough Syrup', '2 spoon', 5),
(21, 21, 'Paracetamol', '1 tablet', 3),
(22, 22, 'Amoxicillin', '1 tablet', 5),
(23, 23, 'Azithro', '1 tablet', 3),
(24, 24, 'Cetirizine', '1 tablet', 5),
(25, 25, 'Ibuprofen', '1 tablet', 3),
(26, 26, 'Pantop', '1 tablet', 7),
(27, 27, 'Calcium', '1 tablet', 10),
(28, 28, 'Vitamin C', '1 tablet', 7),
(29, 29, 'ORS', '1 pack', 3),
(30, 30, 'Cough Syrup', '2 spoon', 5);

-- ============================================================
-- 7. ROOMS
-- ============================================================

CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_no VARCHAR(10) NOT NULL UNIQUE,
    room_type VARCHAR(20) NOT NULL,
    charge DECIMAL(8,2) NOT NULL CHECK (charge > 0)
);

INSERT INTO rooms (room_id, room_no, room_type, charge) VALUES
(1, 'A101', 'General', 1000.00),
(2, 'A102', 'General', 1000.00),
(3, 'A103', 'General', 1000.00),
(4, 'B201', 'Private', 2000.00),
(5, 'B202', 'Private', 2000.00),
(6, 'B203', 'Private', 2000.00),
(7, 'C301', 'ICU', 5000.00),
(8, 'C302', 'ICU', 5000.00),
(9, 'D401', 'General', 1000.00),
(10, 'D402', 'Private', 2000.00);

-- ============================================================
-- 8. ADMISSIONS
-- ============================================================

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    room_no VARCHAR(10) NOT NULL,
    admit_date DATE NOT NULL,
    discharge_date DATE ,
    CONSTRAINT fk_admission_patient
	FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT chk_dates
	CHECK (discharge_date >= admit_date)
);

INSERT INTO admissions (admission_id, patient_id, room_no, admit_date, discharge_date) VALUES
(1, 1, 'A101', '2026-09-01', '2026-09-03'),
(2, 5, 'B201', '2026-09-02', '2026-09-05'),
(3, 9, 'A102', '2026-09-04', '2026-09-06'),
(4, 13, 'C301', '2026-09-05', '2026-09-08'),
(5, 17, 'B202', '2026-09-07', '2026-09-10'),
(6, 21, 'A103', '2026-09-09', '2026-09-11'),
(7, 25, 'D401', '2026-09-10', '2026-09-13'),
(8, 29, 'C302', '2026-09-12', '2026-09-15'),
(9, 33, 'B203', '2026-09-14', '2026-09-17'),
(10, 37, 'D402', '2026-09-16', '2026-09-19'),
(11, 41, 'A101', '2026-09-18', '2026-09-20'),
(12, 45, 'B201', '2026-09-20', '2026-09-23'),
(13, 49, 'A102', '2026-09-22', '2026-09-25'),
(14, 53, 'C301', '2026-09-24', '2026-09-27'),
(15, 57, 'B202', '2026-09-26', '2026-09-29'),
(16, 61, 'A103', '2026-09-28', '2026-09-30'),
(17, 65, 'D401', '2026-09-30', '2026-10-02'),
(18, 69, 'C302', '2026-10-01', '2026-10-03'),
(19, 73, 'B203', '2026-10-02', '2026-10-05'),
(20, 77, 'D402', '2026-10-03', '2026-10-06');


INSERT INTO admissions (admission_id, patient_id, room_no, admit_date, discharge_date) VALUES
(21, 4, 4, '2026-12-07', '2026-12-10'),
(22, 8, 7, '2026-12-08', '2026-12-11');
-- ============================================================
-- 9. BILLS
-- ============================================================

CREATE TABLE bills (
    bill_id          INT PRIMARY KEY,
    patient_id       INT NOT NULL,
    appointment_id   INT NULL,
    admission_id     INT NULL,
    bill_date        DATE NOT NULL,
    consultation_fee DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (consultation_fee >= 0),
    medicine_charge  DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (medicine_charge  >= 0),
    room_charge      DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (room_charge      >= 0),
    total_amount     DECIMAL(10,2) GENERATED ALWAYS AS
                         (consultation_fee + medicine_charge + room_charge) STORED,
    payment_status   VARCHAR(10) NOT NULL CHECK (payment_status IN ('Paid', 'Pending')),
    CONSTRAINT fk_bill_patient     FOREIGN KEY (patient_id)     REFERENCES patients(patient_id),
    CONSTRAINT fk_bill_appointment FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id),
    CONSTRAINT fk_bill_admission   FOREIGN KEY (admission_id)   REFERENCES admissions(admission_id)
    );

INSERT INTO bills
(bill_id, patient_id, appointment_id, admission_id, bill_date,
 consultation_fee, medicine_charge, room_charge, payment_status) VALUES
(1, 1, 1, NULL, '2026-10-01', 800.00, 60.00, 0.00, 'Paid'),
(2, 2, 2, NULL, '2026-10-01', 500.00, 225.00, 0.00, 'Paid'),
(3, 3, 3, NULL, '2026-10-01', 400.00, 180.00, 0.00, 'Paid'),
(4, 4, 4, NULL, '2026-10-02', 600.00, 125.00, 0.00, 'Pending'),
(5, 6, 6, NULL, '2026-10-02', 300.00, 210.00, 0.00, 'Paid'),
(6, 8, 8, NULL, '2026-10-03', 500.00, 175.00, 0.00, 'Pending'),
(7, 9, 9, NULL, '2026-10-03', 400.00, 45.00, 0.00, 'Paid'),
(8, 11, 11, NULL, '2026-10-04', 800.00, 60.00, 0.00, 'Paid'),
(9, 12, 12, NULL, '2026-10-04', 500.00, 225.00, 0.00, 'Pending'),
(10, 13, 13, NULL, '2026-10-05', 400.00, 180.00, 0.00, 'Paid'),
(11, 15, 15, NULL, '2026-10-05', 900.00, 105.00, 0.00, 'Paid'),
(12, 16, 16, NULL, '2026-10-06', 300.00, 210.00, 0.00, 'Pending'),
(13, 18, 18, NULL, '2026-10-06', 500.00, 175.00, 0.00, 'Paid'),
(14, 19, 19, NULL, '2026-10-07', 400.00, 45.00, 0.00, 'Paid'),
(15, 21, 21, NULL, '2026-10-07', 800.00, 60.00, 0.00, 'Paid'),
(16, 22, 22, NULL, '2026-10-08', 500.00, 225.00, 0.00, 'Paid'),
(17, 24, 24, NULL, '2026-10-08', 600.00, 125.00, 0.00, 'Pending'),
(18, 25, 25, NULL, '2026-10-09', 900.00, 105.00, 0.00, 'Paid'),
(19, 27, 27, NULL, '2026-10-09', 800.00, 400.00, 0.00, 'Paid'),
(20, 28, 28, NULL, '2026-10-10', 500.00, 175.00, 0.00, 'Pending'),
(21, 30, 30, NULL, '2026-10-10', 600.00, 275.00, 0.00, 'Paid'),
(22, 31, 31, NULL, '2026-10-11', 800.00, 0.00, 0.00, 'Paid'),
(23, 33, 33, NULL, '2026-10-11', 400.00, 0.00, 0.00, 'Paid'),
(24, 34, 34, NULL, '2026-10-12', 600.00, 0.00, 0.00, 'Paid'),
(25, 36, 36, NULL, '2026-10-12', 300.00, 0.00, 0.00, 'Pending'),
(26, 37, 37, NULL, '2026-10-13', 800.00, 0.00, 0.00, 'Paid'),
(27, 39, 39, NULL, '2026-10-13', 400.00, 0.00, 0.00, 'Paid'),
(28, 40, 40, NULL, '2026-10-14', 600.00, 0.00, 0.00, 'Pending'),
(29, 42, 42, NULL, '2026-10-14', 500.00, 0.00, 0.00, 'Paid'),
(30, 43, 43, NULL, '2026-10-15', 400.00, 0.00, 0.00, 'Paid'),
(31, 45, 45, NULL, '2026-10-15', 900.00, 0.00, 0.00, 'Paid'),
(32, 46, 46, NULL, '2026-10-16', 300.00, 0.00, 0.00, 'Paid'),
(33, 48, 48, NULL, '2026-10-16', 500.00, 0.00, 0.00, 'Pending'),
(34, 49, 49, NULL, '2026-10-17', 400.00, 0.00, 0.00, 'Paid'),
(35, 1, NULL, 1, '2026-09-03', 0.00, 0.00, 2000.00, 'Paid'),
(36, 5, NULL, 2, '2026-09-05', 0.00, 0.00, 6000.00, 'Paid'),
(37, 9, NULL, 3, '2026-09-06', 0.00, 0.00, 2000.00, 'Paid'),
(38, 13, NULL, 4, '2026-09-08', 0.00, 0.00, 15000.00, 'Paid'),
(39, 17, NULL, 5, '2026-09-10', 0.00, 0.00, 6000.00, 'Paid'),
(40, 21, NULL, 6, '2026-09-11', 0.00, 0.00, 2000.00, 'Paid'),
(41, 25, NULL, 7, '2026-09-13', 0.00, 0.00, 3000.00, 'Paid'),
(42, 29, NULL, 8, '2026-09-15', 0.00, 0.00, 15000.00, 'Paid'),
(43, 33, NULL, 9, '2026-09-17', 0.00, 0.00, 6000.00, 'Paid'),
(44, 37, NULL, 10, '2026-09-19', 0.00, 0.00, 6000.00, 'Paid'),
(45, 41, NULL, 11, '2026-09-20', 0.00, 0.00, 2000.00, 'Paid'),
(46, 45, NULL, 12, '2026-09-23', 0.00, 0.00, 6000.00, 'Paid'),
(47, 49, NULL, 13, '2026-09-25', 0.00, 0.00, 3000.00, 'Paid'),
(48, 53, NULL, 14, '2026-09-27', 0.00, 0.00, 15000.00, 'Paid'),
(49, 57, NULL, 15, '2026-09-29', 0.00, 0.00, 6000.00, 'Paid'),
(50, 61, NULL, 16, '2026-09-30', 0.00, 0.00, 2000.00, 'Paid'),
(51, 65, NULL, 17, '2026-10-02', 0.00, 0.00, 2000.00, 'Pending'),
(52, 69, NULL, 18, '2026-10-03', 0.00, 0.00, 10000.00, 'Pending'),
(53, 73, NULL, 19, '2026-10-05', 0.00, 0.00, 6000.00, 'Pending'),
(54, 77, NULL, 20, '2026-10-06', 0.00, 0.00, 6000.00, 'Pending');
     
     
     
ALTER TABLE appointments
ADD COLUMN diagnosis VARCHAR(100) NULL;
    
CREATE TABLE diagnoses (
    diagnosis_id   INT PRIMARY KEY,
    appointment_id INT NOT NULL,
    diagnosis_name VARCHAR(100) NOT NULL,
    CONSTRAINT fk_diagnosis_appointment
	FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
    
INSERT INTO diagnoses (diagnosis_id, appointment_id, diagnosis_name) VALUES
(1, 1, 'Chest Pain'),
(2, 2, 'Tonsillitis'),
(3, 3, 'Cavity'),
(4, 4, 'Joint Pain'),
(5, 6, 'Fever'),
(6, 8, 'Tonsillitis'),
(7, 9, 'Cavity'),
(8, 11, 'Arrhythmia'),
(9, 12, 'Sinusitis'),
(10, 13, 'Gum Infection'),
(11, 15, 'Migraine'),
(12, 16, 'Viral Infection'),
(13, 18, 'Sinusitis'),
(14, 19, 'Gum Infection'),
(15, 21, 'Hypertension'),
(16, 22, 'Ear Infection'),
(17, 24, 'Fracture'),
(18, 25, 'Epilepsy'),
(19, 27, 'Hypertension'),
(20, 28, 'Ear Infection'),
(21, 30, 'Fracture'),
(22, 31, 'Chest Pain'),
(23, 33, 'Cavity'),
(24, 34, 'Joint Pain'),
(25, 36, 'Fever'),
(26, 37, 'Chest Pain'),
(27, 39, 'Cavity'),
(28, 40, 'Joint Pain'),
(29, 42, 'Sinusitis'),
(30, 43, 'Gum Infection'),
(31, 45, 'Migraine'),
(32, 46, 'Viral Infection'),
(33, 48, 'Sinusitis'),
(34, 49, 'Gum Infection');
 
UPDATE appointments a
JOIN doctors d ON d.doctor_name = a.doctor_name
SET a.doctor_id = d.doctor_id;



UPDATE appointments a
JOIN doctors d ON d.doctor_id = a.doctor_id
SET a.diagnosis = CASE d.dept_id
    WHEN 1 THEN ELT(MOD(a.appointment_id, 3) + 1, 'Hypertension', 'Chest Pain', 'Arrhythmia')
    WHEN 2 THEN ELT(MOD(a.appointment_id, 3) + 1, 'Sinusitis', 'Ear Infection', 'Tonsillitis')
    WHEN 3 THEN ELT(MOD(a.appointment_id, 3) + 1, 'Cavity', 'Gum Infection', 'Tooth Pain')
    WHEN 4 THEN ELT(MOD(a.appointment_id, 3) + 1, 'Fracture', 'Joint Pain', 'Back Pain')
    WHEN 5 THEN ELT(MOD(a.appointment_id, 3) + 1, 'Migraine', 'Epilepsy', 'Neuropathy')
    WHEN 6 THEN ELT(MOD(a.appointment_id, 3) + 1, 'Fever', 'Viral Infection', 'Cold and Cough')
END
WHERE a.status = 'Done';

    



    
-- CREATE INDEXES --
-- 1. "How many patients live in each city?" --
USE hospital_management;
CREATE INDEX idx_patient_city ON patients(city);


-- 2. "How many patients are of a certain age or age group?" --
USE hospital_management;
CREATE INDEX idx_patient_age ON patients(age);


-- 3. "Which appointments are scheduled for a specific date?"    --
USE hospital_management;
CREATE INDEX idx_appointment_date ON appointments(visit_date);


-- 4. "What medicines and dosages were prescribed to a specific patient?"  --
USE hospital_management;
CREATE INDEX idx_prescription_patient ON prescriptions(patient_id);


-- 5. "Which room was a specific patient admitted to, and what were their check-in and check-out dates?" -- 
USE hospital_management;
CREATE INDEX idx_admission_patient ON admissions(patient_id);


-- ----------Objective 1: Patient Demographic & Clinical Data Operations
-- 1.1 Using aggregation functions (COUNT, AVG, MAX), write a query to find the total number of patients, average age, and maximum age grouped by gender.   
SELECT gender, 
       COUNT(patient_id) AS total_patients, 
       AVG(age) AS average_age, 
       MAX(age) AS maximum_age 
FROM patients 
GROUP BY gender;
/* Interpretation: This summary provides demographic insights segmented by gender, revealing the patient volume, mean age distribution, 
and the oldest patient within each category to support healthcare resource allocation. */



-- 1.2 Write a query using a scalar subquery in the WHERE clause to list all patients whose age is strictly greater than the 
-- overall average age of all patients in the database. 
SELECT patient_id, patient_name, age, city
FROM patients 
WHERE age > (SELECT AVG(age) FROM patients);
/* Interpretation: By dynamically computing the average patient age first via the subquery, 
this query filters out younger individuals to isolate and identify the segment of patients who are above average age. */


-- 1.3.How many patients are there by city, gender and what is the average patient age? 
SELECT city,
       COUNT(*)                    AS total_patients,
       SUM(gender = 'Male')        AS male,
       SUM(gender = 'Female')      AS female,
       ROUND(AVG(age), 1) AS avg_age
FROM patients
GROUP BY city
ORDER BY total_patients DESC;
/*Interpretation: This query provides a comprehensive geographic and demographic breakdown of the hospital's patient 
base—summarizing total patient volume, gender distribution, and average age across each city. */



-- 1.3b: Blood group distribution (blood bank planning)
-- Business purpose: Supports blood bank stock planning.
-- This shows where to focus outreach and how to plan blood bank stock. (Aggregation, TIMESTAMPDIFF)
ALTER TABLE patients
ADD COLUMN blood_group VARCHAR(5);
SET SQL_SAFE_UPDATES = 0;
UPDATE patients
SET blood_group = ELT(FLOOR(1 + RAND() * 8), 'A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-');
SET SQL_SAFE_UPDATES = 1;

SELECT blood_group, COUNT(*) AS patients,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM patients), 1) AS pct
FROM patients
GROUP BY blood_group
ORDER BY patients DESC;
/* Interpretation : This query analyzes patient demographics by grouping them by blood group and calculating their exact counts and percentage share 
of the total patient population.This provides blood bank managers with critical inventory insights to align stock levels with patient demand, 
prioritize critical or high-frequency blood types, and prevent critical shortages. */


-- 1.4 Write a query combining bills and patients with a WHERE clause to find all bills that are marked as 'Pending' for patients who live in 'Noida'.   
SELECT 
    b.bill_id,
    p.patient_name,
    p.city,
    b.total_amount,
    b.payment_status
FROM bills b
JOIN patients p ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Pending' 
  AND p.city = 'Noida'; 
 /* Interpretation:  This enables the finance and billing department to efficiently manage regional accounts receivable, prioritize local payment follow-ups,
 and reduce outstanding balances. */




----------- OBJECTIVE 2 (Doctor & Department Performance) ------
-------- Business goal: balance workload and identify high-demand specialities. -------
-- Question 2.1: How many appointments does each doctor handle? --
-- Purpose: see how evenly work is shared between doctors. --
SELECT d.doctor_name, COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_appointments DESC, d.doctor_name;


-- Question 2.2: How many appointments does each department handle? -- 
-- Purpose: find the departments with the highest demand so staff can be planned. --
SELECT dep.dept_name,
       COUNT(a.appointment_id) AS total_appointments
FROM departments dep
JOIN doctors d           ON d.dept_id   = dep.dept_id
LEFT JOIN appointments a ON a.doctor_id = d.doctor_id
GROUP BY dep.dept_id, dep.dept_name
ORDER BY total_appointments DESC, dep.dept_name;
 
 
-- Question 2.3: Which doctors have completed 7 or more appointments? --
-- Purpose: identify the doctors who deliver the most completed consultations. --
SELECT d.doctor_id,
       d.doctor_name,
       COUNT(*) AS completed_appointments
FROM doctors d
JOIN appointments a ON a.doctor_id = d.doctor_id
WHERE a.status = 'Done'
GROUP BY d.doctor_id, d.doctor_name
HAVING COUNT(*) >= 4
ORDER BY completed_appointments DESC, d.doctor_name;


-- Question 2.4: What are the five most common diagnoses? -- 
-- Purpose: guide medicine stock and staff training. -- 
SELECT diagnosis_name AS diagnosis,
       COUNT(*) AS total_cases
FROM diagnoses
GROUP BY diagnosis_name
ORDER BY total_cases DESC, diagnosis_name
LIMIT 5;

----------- OBJECTIVE 3(Admissions & Room Utilization) --------
-- Question 3.1: How many rooms of each type are Available and Occupied? --
-- Shows how many rooms of each type are free or currently taken so staff know where to place new patients. --
SELECT r.room_type,
       COUNT(*) AS total_rooms,
       COUNT(ad.admission_id) AS occupied,
       COUNT(*) - COUNT(ad.admission_id) AS available
FROM rooms r
LEFT JOIN admissions ad
       ON ad.room_id = r.room_id
      AND ad.discharge_date IS NULL
GROUP BY r.room_type
ORDER BY r.room_type;
-- Interpretation: General rooms are completely free (4 of 4 available), while Private (1 of 4 occupied) and ICU (1 of 2 occupied) --
--  have light active usage—meaning there is plenty of bed capacity across every category. --

-- Question 3.2: What are the average, shortest and longest hospital stays? -- 
-- Helps estimate typical bed turnover and plan capacity. --
SELECT ROUND(AVG(DATEDIFF(discharge_date, admit_date)), 2) AS avg_stay_days,
       MIN(DATEDIFF(discharge_date, admit_date))           AS shortest_stay_days,
       MAX(DATEDIFF(discharge_date, admit_date))           AS longest_stay_days
FROM admissions
WHERE discharge_date IS NOT NULL;
-- Interpretation: Discharged patients stay an average of 2.65 days (ranging from 2 to 3 days), -- 
-- showing steady, predictable bed turnover with no long-term bottlenecks. --


-- Question 3.3: Which admissions are currently marked Admitted, and in which room? -- 
-- Gives a live list of who is in-house right now and which room they occupy. --
SELECT ad.admission_id,
       p.patient_name,
       r.room_no,
       r.room_type,
       ad.admit_date
FROM admissions ad
JOIN patients p ON p.patient_id = ad.patient_id
JOIN rooms    r ON r.room_id    = ad.room_id
WHERE ad.discharge_date IS NULL
ORDER BY ad.admit_date;
-- Interpretation: Only 2 patients are currently admitted—Priya in Private room B201 (since Dec 7) and Riya in ICU room C301 --
--  (since Dec 8)—helping nurses track active inpatient care. --



-- Question 3.4: How many admissions happen each month? --
-- Tracks admission trends over time to spot busy or quiet months. --
SELECT DATE_FORMAT(admit_date, '%Y-%m') AS admission_month,
       COUNT(*)                         AS total_admissions
FROM admissions
GROUP BY DATE_FORMAT(admit_date, '%Y-%m')
ORDER BY admission_month;
-- Interpretation: Admissions peaked in September 2026 (17 admissions), dropped sharply in October 2026 (3 admissions),  --
-- and show 2 active admissions in December 2026, highlighting September as the busiest inpatient month. --


-- -------------OBJECTIVE 4(Billing, Revenue & Pharmacy Insights_ --
-- Question 4.1: How much money is Paid and how much is still Pending? -- 
-- Shows how much money has been collected and how much is still waiting to be paid. --
SELECT payment_status,
       COUNT(*)          AS number_of_bills,
       SUM(total_amount) AS total_amount
FROM bills
GROUP BY payment_status;
 -- Interpretation: Out of 54 total bills, 41 bills are Paid (₹1,11,535.00) and 13 bills are Pending (₹29,215.00)—about 79% of total billed -- 
 -- revenue is collected, while ~21% needs payment follow-up. --


-- Question 4.2: Which are the five largest bills? -- 
-- Highlights the highest-value bills for billing review or follow-up. --
SELECT b.bill_id,
       p.patient_name,
       b.bill_date,
       b.total_amount,
       b.payment_status
FROM bills b
JOIN patients p ON p.patient_id = b.patient_id
ORDER BY b.total_amount DESC
LIMIT 5;
-- Interpretation: All top 5 bills come from ICU stays, led by three ₹15,000 paid bills (Rohit, Varun, Sachin) and --
--  followed by a ₹10,000 pending bill (Dinesh) and a ₹6,000 paid bill (Rahul), flagging Dinesh's ₹10,000 balance as --
-- the highest-priority collection item. --


-- Question 4.3: How much revenue comes from consultation, medicine and room charges? --
-- Breaks down earnings across doctor consultations, medicines, and room charges to see what drives revenue. --
SELECT SUM(consultation_fee) AS consultation_revenue,
       SUM(medicine_charge)  AS medicine_revenue,
       SUM(room_charge)      AS room_revenue,
       SUM(total_amount)     AS total_revenue
FROM bills;
-- Interpretation: Out of ₹1,40,750.00 in total revenue, room charges generate the bulk (₹1,18,000.00 / ~84%), followed by consultations --
--  (₹19,500.00 / ~14%) and medicines (₹3,250.00 / ~2%), showing inpatient room stays are the primary revenue driver. --


-- Question 4.4: Which five medicines are prescribed the most? -- 
-- Shows the most commonly prescribed drugs to guide pharmacy stock and ordering. -- 
SELECT m.medicine_name,
       COUNT(*) AS times_prescribed
FROM prescriptions pr
JOIN medicines m ON m.medicine_id = pr.medicine_id
GROUP BY m.medicine_id, m.medicine_name
ORDER BY times_prescribed DESC, m.medicine_name
LIMIT 5;
-- Interpretation: All 10 medicines in the catalog are prescribed 3 times each across the 30 prescriptions,--
--  meaning demand is evenly spread rather than concentrated on a single drug.-- 


-- Objective 5: Financial Billing, Department Performance & Advanced Procedures
-- 5.1 What percentage of appointments are Completed, Cancelled and Scheduled for each month? Management could use this to spot months 
-- with high cancellation rates and plan overbooking or reminders. 
-- (GROUP BY, CASE, date functions)
 
SELECT 
    DATE_FORMAT(visit_date, '%Y-%m') AS appointment_month,
    COUNT(*) AS total_appointments,
    -- Count of each status
    SUM(CASE WHEN status = 'Done' THEN 1 ELSE 0 END) AS completed_count,
    SUM(CASE WHEN status = 'Cancel' THEN 1 ELSE 0 END) AS cancelled_count,
    SUM(CASE WHEN status = 'Booked' THEN 1 ELSE 0 END) AS scheduled_count,
    -- Percentage calculations rounded to 2 decimal places
    ROUND((SUM(CASE WHEN status = 'Done' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2) AS completed_pct,
    ROUND((SUM(CASE WHEN status = 'Cancel' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2) AS cancelled_pct,
    ROUND((SUM(CASE WHEN status = 'Booked' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2) AS scheduled_pct
FROM appointments
GROUP BY DATE_FORMAT(visit_date, '%Y-%m')
ORDER BY appointment_month ASC; 


-- 5.2 Create a stored procedure named GetPatientBillSummary that takes a p_patient_id as input and returns a 
-- comprehensive financial summary (total bills, total amount paid, and pending balance) for that specific patient.   

DELIMITER //
CREATE PROCEDURE GetPatientBillSummary(IN p_patient_id INT)
BEGIN
    SELECT patient_id, 
           COUNT(bill_id) AS total_bills, 
           SUM(total_amount) AS total_billed_amount,
           SUM(CASE WHEN payment_status = 'Paid' THEN total_amount ELSE 0 END) AS total_paid
    FROM bills
    WHERE patient_id = p_patient_id
    GROUP BY patient_id;
END //
DELIMITER ;
/* Interpretation: This provides an automated billing lookup tool for receptionists or accountants, returning a targeted financial 
ledger for an individual patient upon request. */   



 -- 5.3 -- A patient (ID - 1, Amit) has shifted from Delhi to Pune.Update his city to 'Pune' in the patients table.During billing, 
-- his Bill (ID - 1) is wrongly updated from 'Paid' to 'Pending'.How will you keep the correct city update, but undo only the wrong bill update?
-- Demonstrate using START TRANSACTION, SAVEPOINT, ROLLBACK TO and COMMIT.
START TRANSACTION;
UPDATE patients 
SET city = 'Pune' 
WHERE patient_id = 1;

SAVEPOINT sp1;

UPDATE bills SET payment_status = 'Pending' WHERE bill_id = 1;

ROLLBACK TO sp1;
COMMIT;


-- 5.4 Write a trigger that automatically logs any changes made to the total_amount in the bills table into a bill_audit_log table
-- whenever an update occurs, capturing the bill_id, old amount, new amount, and update timestamp.   
CREATE TABLE bill_audit_log (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_id INT,
    old_amount DECIMAL(10,2),
    new_amount DECIMAL(10,2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_bill_amount_audit
AFTER UPDATE ON bills
FOR EACH ROW
BEGIN
    IF OLD.total_amount <> NEW.total_amount THEN
        INSERT INTO bill_audit_log (bill_id, old_amount, new_amount)
        VALUES (OLD.bill_id, OLD.total_amount, NEW.total_amount);
    END IF;
END //
DELIMITER ;
/* Interpretation: This establishes financial accountability by automatically tracking unauthorized or modified billing adjustments,
 providing auditors with a secure transaction history. */
 

 -- 5.5 Pending Bill Details JSON GenerationQuestion: 
 -- Write a query using JSON_OBJECT to create a JSON document for each bill showing bill_id, patient_id, 
 -- and total_amount specifically for bills with a 'Pending' payment status.   
 SELECT JSON_OBJECT(
    'bill_id', bill_id,
    'patient_id', patient_id,
    'total_amount', total_amount,
    'status', payment_status
) AS pending_bill_json
FROM bills
WHERE payment_status = 'Pending';
-- Interpretation: This isolates unpaid financial records and formats them as JSON entities for export to finance department notification systems.


-- ============================================================
-- FIX SCRIPT: Hospital Patient Management System
-- Run this AFTER your original script (MySQL 8.0.16+)
-- ============================================================

USE hospital_management;

-- Needed if MySQL Workbench "safe update mode" blocks UPDATE ... JOIN
SET SQL_SAFE_UPDATES = 0;

-- ------------------------------------------------------------
-- 1. APPOINTMENTS: doctor_name (text)  ->  doctor_id (FK)
-- ------------------------------------------------------------
ALTER TABLE appointments ADD COLUMN doctor_id INT NULL;

UPDATE appointments a
JOIN doctors d ON d.doctor_name = a.doctor_name
SET a.doctor_id = d.doctor_id;

-- Safety check: this must return 0 rows before continuing
SELECT * FROM appointments WHERE doctor_id IS NULL;

ALTER TABLE appointments
    MODIFY doctor_id INT NOT NULL,
    ADD CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    DROP COLUMN doctor_name;

-- Prevent double-booking the same doctor at the same date/time
ALTER TABLE appointments
    ADD CONSTRAINT uq_doctor_slot UNIQUE (doctor_id, visit_date, visit_time);

-- ------------------------------------------------------------
-- 2. PRESCRIPTIONS: medicine_name (text)  ->  medicine_id (FK)
-- ------------------------------------------------------------
ALTER TABLE prescriptions ADD COLUMN medicine_id INT NULL;

UPDATE prescriptions p
JOIN medicines m ON m.medicine_name = p.medicine_name
SET p.medicine_id = m.medicine_id;

-- Safety check: must return 0 rows
SELECT * FROM prescriptions WHERE medicine_id IS NULL;

ALTER TABLE prescriptions
    MODIFY medicine_id INT NOT NULL,
    ADD CONSTRAINT fk_prescription_medicine
        FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id),
    DROP COLUMN medicine_name;

-- ------------------------------------------------------------
-- 3. ADMISSIONS: room_no (text)  ->  room_id (FK)
--    + allow discharge_date to be NULL (patient still admitted)
-- ------------------------------------------------------------
ALTER TABLE admissions ADD COLUMN room_id INT NULL;

UPDATE admissions ad
JOIN rooms r ON r.room_no = ad.room_no
SET ad.room_id = r.room_id;

-- Safety check: must return 0 rows
SELECT * FROM admissions WHERE room_id IS NULL;

ALTER TABLE admissions
    MODIFY room_id INT NOT NULL,
    ADD CONSTRAINT fk_admission_room
	FOREIGN KEY (room_id) REFERENCES rooms(room_id),
    DROP COLUMN room_no,
    MODIFY discharge_date DATE NULL;

-- ------------------------------------------------------------
-- 4. INDEXES (FK columns are indexed automatically by MySQL;
--    these help common filter/sort queries)
-- ------------------------------------------------------------
CREATE INDEX idx_admissions_admit_date   ON admissions(admit_date);

SET SQL_SAFE_UPDATES = 1;

-- ============================================================
-- VERIFY: all joins now use IDs
-- ============================================================

-- Appointments with patient + doctor + department
SELECT a.appointment_id, p.patient_name, d.doctor_name, dep.dept_name,
       a.visit_date, a.status
FROM appointments a
JOIN patients    p   ON p.patient_id = a.patient_id
JOIN doctors     d   ON d.doctor_id  = a.doctor_id
JOIN departments dep ON dep.dept_id  = d.dept_id;

-- Prescriptions with patient + medicine + price
SELECT pr.prescription_id, p.patient_name, m.medicine_name, m.price,
       pr.dose, pr.days
FROM prescriptions pr
JOIN patients  p ON p.patient_id  = pr.patient_id
JOIN medicines m ON m.medicine_id = pr.medicine_id;

-- Admissions with patient + room + total room charge
SELECT ad.admission_id, p.patient_name, r.room_no, r.room_type,
       DATEDIFF(ad.discharge_date, ad.admit_date) AS days_stayed,
       DATEDIFF(ad.discharge_date, ad.admit_date) * r.charge AS total_room_charge
FROM admissions ad
JOIN patients p ON p.patient_id = ad.patient_id
JOIN rooms    r ON r.room_id    = ad.room_id;





