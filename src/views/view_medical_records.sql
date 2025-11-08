CREATE OR REPLACE VIEW v_medical_records_admin AS
SELECT
  record_id, patient_id, doctor_id, pharmacist_id, visit_date,
  chief_complaint, present_illness, physical_examination, vital_signs,
  diagnosis, treatment_plan, medication_prescribed, follow_up_instructions,
  doctor_notes, cost_amount, dept_id
FROM medical_records
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_medical_records_doctor AS
SELECT
  record_id, patient_id, doctor_id, pharmacist_id, visit_date,
  chief_complaint, present_illness, physical_examination, vital_signs,
  diagnosis, treatment_plan, medication_prescribed, follow_up_instructions,
  doctor_notes, cost_amount, dept_id
FROM medical_records
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_medical_records_nurse AS
SELECT
  record_id, patient_id, doctor_id, pharmacist_id, visit_date,
  chief_complaint, present_illness, physical_examination, vital_signs,
  diagnosis, treatment_plan, medication_prescribed, follow_up_instructions,
  doctor_notes, cost_amount, dept_id
FROM medical_records
WHERE is_soft_delete = 0;


CREATE OR REPLACE VIEW v_medical_records_pharmacist AS
SELECT
  record_id, patient_id, pharmacist_id,
  diagnosis,
  medication_prescribed
FROM medical_records
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_medical_records_receptionist AS
SELECT
  record_id, patient_id, pharmacist_id,
  cost_amount
FROM medical_records
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_medical_records_patient AS
SELECT
  record_id, patient_id, doctor_id, pharmacist_id,
  visit_date,
  chief_complaint, present_illness, physical_examination, vital_signs,
  diagnosis, treatment_plan, medication_prescribed, follow_up_instructions,
  doctor_notes,
  cost_amount, 
  dept_id
FROM medical_records
WHERE is_soft_delete = 0;
