CREATE OR REPLACE VIEW v_department_admin AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone, budget
FROM department
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_department_doctor AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone
FROM department
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_department_nurse AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone
FROM department
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_department_labtech AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone
FROM department
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_department_pharmacist AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone
FROM department
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_department_receptionist AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone
FROM department
WHERE is_soft_delete = 0;

CREATE OR REPLACE VIEW v_department_patient AS
SELECT
  dept_id, dept_name, dept_head_id, address,
  phone
FROM department
WHERE is_soft_delete = 0;