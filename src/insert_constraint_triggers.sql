--Restrct insert operation on login table
CREATE OR REPLACE TRIGGER login_on_insert
BEFORE INSERT ON login
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'DOCTOR' OR v_role = 'NURSE' OR v_role = 'LAB_TECH' OR v_role = 'PHARMACIST' 
  OR v_role = 'RECEPTIONIST' OR v_role = 'PATIENT' THEN
    RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;

--Restrct insert operation on department table
CREATE OR REPLACE TRIGGER department_on_insert
BEFORE INSERT ON department
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'DOCTOR' OR v_role = 'NURSE' OR v_role = 'LAB_TECH' OR v_role = 'PHARMACIST' 
  OR v_role = 'RECEPTIONIST' OR v_role = 'PATIENT' THEN
    RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;
/

--Restrct insert operation on staff table
CREATE OR REPLACE TRIGGER staff_on_insert
BEFORE INSERT ON staff
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'DOCTOR' OR v_role = 'NURSE' OR v_role = 'LAB_TECH' OR v_role = 'PHARMACIST' 
  OR v_role = 'RECEPTIONIST' OR v_role = 'PATIENT' THEN
    RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;
/

--Restrct insert operation on patients table
CREATE OR REPLACE TRIGGER patients_on_insert
BEFORE INSERT ON patients
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'DOCTOR' OR v_role = 'NURSE' OR v_role = 'LAB_TECH' OR v_role = 'PHARMACIST' 
  OR v_role = 'RECEPTIONIST' OR v_role = 'PATIENT' THEN
    RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;
/

--Restrct update operation on patients table
CREATE OR REPLACE TRIGGER patients_on_update
BEFORE UPDATE ON patients
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'PATIENT' THEN
    IF UPDATING('dept_id') OR UPDATING('primary_doctor_id') THEN
      RAISE_APPLICATION_ERROR(-20002, 'Update not allowed');
    END IF;
  END IF;
END;
/

--Restrct insert operation on medical_records table
CREATE OR REPLACE TRIGGER medical_records_on_insert
BEFORE INSERT ON medical_records
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'NURSE' OR v_role = 'PHARMACIST' OR v_role = 'LAB_TECH' OR v_role = 'RECEPTIONIST' OR v_role = 'PATIENT' 
  THEN
      RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;
/

--Restrct insert operation on lab_tests table
CREATE OR REPLACE TRIGGER lab_tests_on_insert
BEFORE INSERT ON lab_tests
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'NURSE' OR v_role = 'PHARMACIST' OR v_role = 'LAB_TECH' OR v_role = 'RECEPTIONIST' OR v_role = 'DOCTOR' OR v_role = 'PATIENT' 
  THEN
      RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;
/

--Restrct insert operation on prescriptions table
CREATE OR REPLACE TRIGGER prescriptions_on_insert
BEFORE INSERT ON prescriptions
FOR EACH ROW
DECLARE
  v_role VARCHAR2(30);
BEGIN
  v_role := sec_util.role_();
  IF v_role = 'NURSE' OR  v_role = 'DOCTOR' OR v_role = 'PHARMACIST' OR v_role = 'LAB_TECH' OR v_role = 'RECEPTIONIST' OR v_role = 'PATIENT' 
  THEN
      RAISE_APPLICATION_ERROR(-20001, 'Insert not allowed');
  END IF;
END;
/
