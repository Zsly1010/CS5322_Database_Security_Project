CREATE OR REPLACE VIEW v_lab_tests_admin AS
SELECT
  test_id, patient_id, doctor_id, lab_tech_id, dept_id,
  test_name, specimen_type, collection_date, received_date,
  test_date, report_date, result_value, reference_range,
  abnormal_flag, technician_notes, doctor_interpretation, status, cost_amount 
FROM lab_tests
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_lab_tests_doctor AS
SELECT
  test_id, patient_id, doctor_id, lab_tech_id, dept_id,
  test_name, specimen_type, collection_date, received_date,
  test_date, report_date, result_value, reference_range,
  abnormal_flag, technician_notes, doctor_interpretation, status, cost_amount 
FROM lab_tests
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_lab_tests_nurse AS
SELECT
  test_id, patient_id, doctor_id, lab_tech_id, dept_id,
  test_name, specimen_type, collection_date, received_date,
  test_date, report_date, result_value, reference_range,
  abnormal_flag, technician_notes, doctor_interpretation, status, cost_amount 
FROM lab_tests
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_lab_tests_labtech AS
SELECT
  test_id, patient_id, doctor_id, lab_tech_id, dept_id,
  test_name, specimen_type, collection_date, received_date,
  test_date, report_date, result_value, reference_range,
  abnormal_flag, technician_notes, doctor_interpretation, status, cost_amount 
FROM lab_tests
WHERE is_soft_delete = 0;


CREATE OR REPLACE VIEW v_lab_tests_patient AS
SELECT
  test_id, patient_id, doctor_id, lab_tech_id, dept_id,
  test_name, specimen_type, collection_date, received_date,
  test_date, report_date, result_value, reference_range,
  abnormal_flag, technician_notes, doctor_interpretation, status, cost_amount 
FROM lab_tests
WHERE is_soft_delete = 0;
