-- Inserting login records for all staff members from the test data
INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(1, 'admin_001', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 100, NULL, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(2, 'dr_zhang', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 201, NULL, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(3, 'dr_li', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 203, NULL, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(4, 'nurse_li', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 301, NULL, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(5, 'lab_wang', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 401, NULL, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(6, 'pharma_chen', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 501, NULL, 0);


-- Inserting login records for all patients from the test data
INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(7, 'p_smith_601', 'hashed_password_placeholder', 'salt_placeholder', 'patient', NULL, 601, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(8, 'p_johnson_602', 'hashed_password_placeholder', 'salt_placeholder', 'patient', NULL, 602, 0);

INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(9, 'p_brown_603', 'hashed_password_placeholder', 'salt_placeholder', 'patient', NULL, 603, 0);

COMMIT;

-- Create roles for access control
CREATE ROLE C##ADMIN;
CREATE ROLE C##DOCTOR;
CREATE ROLE C##NURSE;
CREATE ROLE C##LAB_TECH;
CREATE ROLE C##PHARMACIST;
CREATE ROLE C##RECEPTIONIST;
CREATE ROLE C##PATIENT;

-- Privileges for the Admin role
GRANT ALL ON v_department_admin TO C##ADMIN;
GRANT ALL ON v_staff_admin TO C##ADMIN;
GRANT ALL ON v_patients_admin TO C##ADMIN;
GRANT ALL ON v_medical_records_admin TO C##ADMIN;
GRANT ALL ON v_lab_tests_admin TO C##ADMIN;
GRANT ALL ON v_prescriptions_admin TO C##ADMIN;

GRANT ALL ON department TO C##ADMIN;
GRANT ALL ON staff TO C##ADMIN;
GRANT ALL ON patients TO C##ADMIN;
GRANT ALL ON medical_records TO C##ADMIN;
GRANT ALL ON lab_tests TO C##ADMIN;
GRANT ALL ON prescriptions TO C##ADMIN;
GRANT ALL ON login TO C##ADMIN;

-- Privileges for the Doctor role
GRANT ALL ON v_department_doctor TO C##DOCTOR;
GRANT ALL ON v_staff_doctor TO C##DOCTOR;
GRANT ALL ON v_patients_doctor TO C##DOCTOR;
GRANT ALL ON v_medical_records_doctor TO C##DOCTOR;
GRANT ALL ON v_lab_tests_doctor TO C##DOCTOR;
GRANT ALL ON v_prescriptions_doctor TO C##DOCTOR;

-- Privileges for the Nurse role
GRANT ALL ON v_department_nurse TO C##NURSE;
GRANT ALL ON v_staff_nurse TO C##NURSE;
GRANT ALL ON v_patients_nurse TO C##NURSE;
GRANT ALL ON v_medical_records_nurse TO C##NURSE;
GRANT ALL ON v_lab_tests_nurse TO C##NURSE;
GRANT ALL ON v_prescriptions_nurse TO C##NURSE;

-- Privileges for the Lab Technician role
GRANT ALL ON v_department_labtech TO C##LAB_TECH;
GRANT ALL ON v_staff_labtech TO C##LAB_TECH;
GRANT ALL ON v_patients_labtech TO C##LAB_TECH;
-- GRANT ALL ON v_medical_records_labtech TO C##LAB_TECH;
GRANT ALL ON v_lab_tests_labtech TO C##LAB_TECH;
-- GRANT ALL ON v_prescriptions_labtech TO C##LAB_TECH;

-- Privileges for the Pharmacist role
GRANT ALL ON v_department_pharmacist TO C##PHARMACIST;
GRANT ALL ON v_staff_pharmacist TO C##PHARMACIST;
GRANT ALL ON v_patients_pharmacist TO C##PHARMACIST;
GRANT ALL ON v_medical_records_pharmacist TO C##PHARMACIST;
-- GRANT ALL ON v_lab_tests_pharmacist TO C##PHARMACIST;
GRANT ALL ON v_prescriptions_pharmacist TO C##PHARMACIST;

-- Privileges for the Receptionist role
GRANT ALL ON v_department_receptionist TO C##RECEPTIONIST;
GRANT ALL ON v_staff_receptionist TO C##RECEPTIONIST;
GRANT ALL ON v_patients_receptionist TO C##RECEPTIONIST;
GRANT ALL ON v_medical_records_receptionist TO C##RECEPTIONIST;
-- GRANT ALL ON v_lab_tests_receptionist TO C##RECEPTIONIST;
GRANT ALL ON v_prescriptions_receptionist TO C##RECEPTIONIST;

-- Privileges for the Patient role
GRANT ALL ON v_department_patient TO C##PATIENT;
GRANT ALL ON v_staff_patient TO C##PATIENT;
GRANT ALL ON v_patients_patient TO C##PATIENT;
GRANT ALL ON v_medical_records_patient TO C##PATIENT;
GRANT ALL ON v_lab_tests_patient TO C##PATIENT;
GRANT ALL ON v_prescriptions_patient TO C##PATIENT;

