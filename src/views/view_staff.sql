CREATE OR REPLACE VIEW v_staff_admin AS
SELECT
  staff_id, email, phone,
  first_name, last_name, role_type, dept_id, hire_date, specialty, salary
FROM staff
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_staff_doctor AS
SELECT
  email, phone,
  first_name, last_name, role_type, dept_id, hire_date, specialty, salary
FROM staff
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_staff_nurse AS
SELECT
  email, phone,
  first_name, last_name, role_type, dept_id, hire_date, specialty, salary
FROM staff
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_staff_labtech AS
SELECT
  email, phone,
  first_name, last_name, role_type, dept_id, hire_date, specialty, salary
FROM staff
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_staff_pharmacist AS
SELECT
  email, phone,
  first_name, last_name, role_type, dept_id, hire_date, specialty, salary
FROM staff
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_staff_receptionist AS
SELECT
  email, phone,
  first_name, last_name, role_type, dept_id, hire_date, specialty, salary
FROM staff
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_staff_patient AS
SELECT
  first_name, last_name, role_type, dept_id, specialty
FROM staff
WHERE is_soft_delete = 0;