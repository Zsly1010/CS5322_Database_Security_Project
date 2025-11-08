CREATE OR REPLACE VIEW v_prescriptions_admin AS
SELECT
  prescription_id, patient_id, doctor_id, dept_id, 
  prescription_date, diagnosis_description, total_amount,
  status, valid_until, pharmacist_id, dispensed_date,
  dispensing_notes, drug_interaction_check, allergy_check 
FROM prescriptions
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_prescriptions_doctor AS
SELECT
  prescription_id, patient_id, doctor_id, dept_id, 
  prescription_date, diagnosis_description, total_amount,
  status, valid_until, pharmacist_id, dispensed_date,
  dispensing_notes, drug_interaction_check, allergy_check 
FROM prescriptions
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_prescriptions_nurse AS
SELECT
  prescription_id, patient_id, doctor_id, dept_id, 
  prescription_date, diagnosis_description,
  status, valid_until, dispensed_date
FROM prescriptions
WHERE is_soft_delete = 0;


CREATE OR REPLACE VIEW v_prescriptions_pharmacist AS
SELECT
  prescription_id, patient_id, doctor_id, dept_id, 
  prescription_date, diagnosis_description, total_amount,
  status, valid_until, pharmacist_id, dispensed_date,
  dispensing_notes, drug_interaction_check, allergy_check 
FROM prescriptions
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_prescriptions_receptionist AS
SELECT
  prescription_id, patient_id, doctor_id, dept_id, 
  prescription_date, total_amount,
  status, dispensed_date 
FROM prescriptions
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_prescriptions_patient AS
SELECT
  prescription_id, patient_id, doctor_id, dept_id, 
  prescription_date, diagnosis_description, total_amount,
  status, valid_until, pharmacist_id, dispensed_date,
  dispensing_notes, drug_interaction_check, allergy_check 
FROM prescriptions
WHERE is_soft_delete = 0;
