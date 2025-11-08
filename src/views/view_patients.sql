CREATE OR REPLACE VIEW v_patients_admin AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, phone, email,
  address, emergency_contact_phone, insurance_number, blood_type, allergies, chronic_conditions,
  family_history, social_security_number, dept_id, primary_doctor_id
FROM patients
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_patients_doctor AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, phone, email,
  address, emergency_contact_phone, insurance_number, blood_type, allergies, chronic_conditions,
  family_history, dept_id, primary_doctor_id
FROM patients
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_patients_nurse AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, phone, email,
  address, emergency_contact_phone, blood_type, allergies, chronic_conditions, dept_id, primary_doctor_id
FROM patients
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_patients_labtech AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, blood_type
FROM patients
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_patients_pharmacist AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, allergies, chronic_conditions
FROM patients
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_patients_receptionist AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, phone, email,
  address, insurance_number
FROM patients
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_patients_patient AS
SELECT
  patient_id, first_name, last_name, date_of_birth, gender, phone, email,
  address, emergency_contact_phone, insurance_number, blood_type, allergies, chronic_conditions,
  family_history, social_security_number, dept_id, primary_doctor_id
FROM patients
WHERE is_soft_delete = 0;