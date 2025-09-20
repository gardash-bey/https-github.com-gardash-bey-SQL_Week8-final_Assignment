-- clinic_booking.sql
-- Clinic Booking System (Normalized up to 3NF)

DROP DATABASE IF EXISTS clinic_booking;
CREATE DATABASE clinic_booking
  CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;
USE clinic_booking;

-- ----------------------------
-- Patients Table
-- ----------------------------
CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  date_of_birth DATE NOT NULL,
  gender ENUM('Male','Female','Other') NOT NULL,
  phone VARCHAR(20) UNIQUE,
  email VARCHAR(150) UNIQUE,
  address VARCHAR(255)
) ENGINE=InnoDB;

-- ----------------------------
-- Specializations Table
-- ----------------------------
CREATE TABLE specializations (
  specialization_id INT AUTO_INCREMENT PRIMARY KEY,
  specialization_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ----------------------------
-- Doctors Table
-- ----------------------------
CREATE TABLE doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  phone VARCHAR(20) UNIQUE,
  email VARCHAR(150) UNIQUE,
  specialization_id INT NOT NULL,
  FOREIGN KEY (specialization_id) REFERENCES specializations(specialization_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------
-- Appointments Table
-- ----------------------------
CREATE TABLE appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_date DATETIME NOT NULL,
  status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
  notes TEXT,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  UNIQUE KEY uq_patient_doctor_datetime (patient_id, doctor_id, appointment_date)
) ENGINE=InnoDB;

-- ----------------------------
-- Treatments Table
-- ----------------------------
CREATE TABLE treatments (
  treatment_id INT AUTO_INCREMENT PRIMARY KEY,
  treatment_name VARCHAR(150) NOT NULL UNIQUE,
  cost DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

-- ----------------------------
-- Appointment_Treatments (Many-to-Many)
-- ----------------------------
CREATE TABLE appointment_treatments (
  appointment_id INT NOT NULL,
  treatment_id INT NOT NULL,
  PRIMARY KEY (appointment_id, treatment_id),
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  FOREIGN KEY (treatment_id) REFERENCES treatments(treatment_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------
-- Payments Table
-- ----------------------------
CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL UNIQUE,
  amount DECIMAL(10,2) NOT NULL,
  payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  method ENUM('Cash','Card','Insurance') NOT NULL,
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;

