--Restrict select and delete operation on login table
CREATE OR REPLACE FUNCTION fn_login_SD_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  RETURN '1=0';
END;

BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'LOGIN',
    policy_name     => 'LOGIN_SD_RLS',
    function_schema => 'system',
    policy_function => 'fn_login_SD_rls',
    statement_types => 'SELECT, DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'LOGIN',
    policy_name   => 'LOGIN_SD_RLS'
  );
END;

--Restrict update operation on login table
CREATE OR REPLACE FUNCTION fn_login_U_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    WHEN 'DOCTOR' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    WHEN 'NURSE' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    WHEN 'LAB_TECH' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    WHEN 'PHARMACIST' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    WHEN 'RECEPTIONIST' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    WHEN 'PATIENT' THEN
        v_predicate := 'is_soft_delete = 0 AND user_id = sec_util.staff_id_()';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;

BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'LOGIN',
    policy_name     => 'LOGIN_U_RLS',
    function_schema => 'system',
    policy_function => 'fn_login_U_rls',
    statement_types => 'UPDATE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'LOGIN',
    policy_name   => 'LOGIN_U_RLS'
  );
END;

--Restrict delete and update operation on department table
CREATE OR REPLACE FUNCTION fn_department_DU_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'DEPARTMENT',
    policy_name     => 'DEPARTMENT_DU_RLS',
    function_schema => 'system',
    policy_function => 'FN_DEPARTMENT_DU_RLS',
    statement_types => 'UPDATE, DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'DEPARTMENT',
    policy_name   => 'DEPARTMENT_DU_RLS'
  );
END;

--Restrict delete operation on staff table
CREATE OR REPLACE FUNCTION fn_staff_D_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';   
    ELSE
      v_predicate := '1 = 0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'STAFF',
    policy_name     => 'STAFF_D_RLS',
    function_schema => 'system',
    policy_function => 'FN_STAFF_D_RLS',
    statement_types => 'DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'STAFF',
    policy_name   => 'STAFF_D_RLS'
  );
END;

--Restrict select operation on staff table
CREATE OR REPLACE FUNCTION fn_staff_S_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND staff_id = sec_util.staff_id_()';
    WHEN 'NURSE' THEN
      v_predicate := 'is_soft_delete = 0 AND staff_id = sec_util.staff_id_()';
    WHEN 'LAB_TECH' THEN
      v_predicate := 'is_soft_delete = 0 AND staff_id = sec_util.staff_id_()';
    WHEN 'PHARMACIST' THEN
      v_predicate := 'is_soft_delete = 0 AND staff_id = sec_util.staff_id_()';
    WHEN 'RECEPTIONIST' THEN
      v_predicate := 'is_soft_delete = 0 AND staff_id = sec_util.staff_id_()';
    WHEN 'PATIENT' THEN
      v_predicate := 'is_soft_delete = 0';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'STAFF',
    policy_name     => 'STAFF_S_RLS',
    function_schema => 'system',
    policy_function => 'FN_STAFF_S_RLS',
    statement_types => 'SELECT',
    sec_relevant_cols => 'salary',
    sec_relevant_cols_opt => dbms_rls.ALL_ROWS
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'STAFF',
    policy_name   => 'STAFF_S_RLS'
  );
END;

--Restrict update operation on staff table
CREATE OR REPLACE FUNCTION fn_staff_U_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'STAFF',
    policy_name     => 'STAFF_U_RLS',
    function_schema => 'system',
    policy_function => 'FN_STAFF_U_RLS',
    statement_types => 'UPDATE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'STAFF',
    policy_name   => 'STAFF_U_RLS'
  );
END;

--Restrict select and update operation on patients table
CREATE OR REPLACE FUNCTION fn_patients_S_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND primary_doctor_id = sec_util.staff_id_()';
    WHEN 'NURSE' THEN
      v_predicate := 'is_soft_delete = 0 AND dept_id = sec_util.dept_id_() ';
    WHEN 'LAB_TECH' THEN
      v_predicate := 'is_soft_delete = 0 AND patient_id IN (select patient_id from lab_tests where lab_tech_id = sec_util.staff_id_())';
    WHEN 'PHARMACIST' THEN
      v_predicate := 'is_soft_delete = 0 AND patient_id IN (select patient_id from prescriptions where pharmacist_id = sec_util.staff_id_())';
    WHEN 'RECEPTIONIST' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'PATIENT' THEN
      v_predicate := 'is_soft_delete = 0 AND patient_id = sec_util.patient_id_()';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'PATIENTS',
    policy_name     => 'PATIENTS_S_RLS',
    function_schema => 'system',
    policy_function => 'FN_PATIENTS_S_RLS',
    statement_types => 'SELECT,UPDATE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'PATIENTS',
    policy_name   => 'PATIENTS_S_RLS'
  );
END;

--Restrict delete operation on patients table
CREATE OR REPLACE FUNCTION fn_patients_D_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'PATIENTS',
    policy_name     => 'PATIENTS_D_RLS',
    function_schema => 'system',
    policy_function => 'FN_PATIENTS_D_RLS',
    statement_types => 'DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'PATIENTS',
    policy_name   => 'PATIENTS_D_RLS'
  );
END;

--Restrict select operation on medical_records table
CREATE OR REPLACE FUNCTION fn_medical_records_S_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND doctor_id = sec_util.staff_id_()';
      WHEN 'NURSE' THEN
      v_predicate := 'is_soft_delete = 0 AND dept_id = sec_util.dept_id_()';
      WHEN 'PHARMACIST' THEN
      v_predicate := 'is_soft_delete = 0 AND pharmacist_id = sec_util.staff_id_()';
      WHEN 'RECEPTIONIST' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'PATIENT' THEN
      v_predicate := 'is_soft_delete = 0 AND patient_id = sec_util.patient_id_()';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'MEDICAL_RECORDS',
    policy_name     => 'MEDICAL_RECORDS_S_RLS',
    function_schema => 'system',
    policy_function => 'FN_MEDICAL_RECORDS_S_RLS',
    statement_types => 'SELECT',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'MEDICAL_RECORDS',
    policy_name   => 'MEDICAL_RECORDS_S_RLS'
  );
END;

--Restrict update operation on medical_records table
CREATE OR REPLACE FUNCTION fn_medical_records_U_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND doctor_id = sec_util.staff_id_()';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'MEDICAL_RECORDS',
    policy_name     => 'MEDICAL_RECORDS_U_RLS',
    function_schema => 'system',
    policy_function => 'FN_MEDICAL_RECORDS_U_RLS',
    statement_types => 'UPDATE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'MEDICAL_RECORDS',
    policy_name   => 'MEDICAL_RECORDS_U_RLS'
  );
END;

--Restrict delete operation on medical_records table
CREATE OR REPLACE FUNCTION fn_medical_records_D_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    ELSE
      v_predicate := '1=0';
  END CASE;

  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'MEDICAL_RECORDS',
    policy_name     => 'MEDICAL_RECORDS_D_RLS',
    function_schema => 'system',
    policy_function => 'FN_MEDICAL_RECORDS_D_RLS',
    statement_types => 'DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'MEDICAL_RECORDS',
    policy_name   => 'MEDICAL_RECORDS_D_RLS'
  );
END;

--Restrict select operation on lab_tests table
CREATE OR REPLACE FUNCTION fn_lab_tests_S_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND doctor_id = sec_util.staff_id_()';
    WHEN 'NURSE' THEN
      v_predicate := 'is_soft_delete = 0 AND dept_id = sec_util.dept_id_()';
    WHEN 'LAB_TECH' THEN
      v_predicate := 'is_soft_delete = 0 AND lab_tech__id = sec_util.staff_id_()';
    WHEN 'PATIENT' THEN
      v_predicate := 'is_soft_delete = 0 AND patient_id = sec_util.patient_id_()';
    ELSE
      v_predicate := '1=0';
  END CASE;
  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'LAB_TESTS',
    policy_name     => 'LAB_TESTS_S_RLS',
    function_schema => 'system',
    policy_function => 'FN_LAB_TESTS_S_RLS',
    statement_types => 'SELECT',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'LAB_TESTS',
    policy_name   => 'LAB_TESTS_S_RLS'
  );
END;

--Restrict update operation on lab_tests table
CREATE OR REPLACE FUNCTION fn_lab_tests_U_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    WHEN 'LAB_TECH' THEN
      v_predicate := 'is_soft_delete = 0 AND lab_tech__id = sec_util.staff_id_()';
    ELSE
      v_predicate := '1=0';
  END CASE;
  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'LAB_TESTS',
    policy_name     => 'LAB_TESTS_U_RLS',
    function_schema => 'system',
    policy_function => 'FN_LAB_TESTS_U_RLS',
    statement_types => 'UPDATE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'LAB_TESTS',
    policy_name   => 'LAB_TESTS_U_RLS'
  );
END;

--Restrict delete operation on lab_tests table
CREATE OR REPLACE FUNCTION fn_lab_tests_D_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';
    ELSE
      v_predicate := '1=0';
  END CASE;
  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'LAB_TESTS',
    policy_name     => 'LAB_TESTS_D_RLS',
    function_schema => 'system',
    policy_function => 'FN_LAB_TESTS_D_RLS',
    statement_types => 'DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'LAB_TESTS',
    policy_name   => 'LAB_TESTS_D_RLS'
  );
END;

--Restrict select operation on prescriptions table
CREATE OR REPLACE FUNCTION fn_prescriptions_S_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';

    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND doctor_id = sec_util.staff_id_()';

    WHEN 'NURSE' THEN
      v_predicate := 'is_soft_delete = 0 AND dept_id = sec_util.dept_id_()';

    WHEN 'PHARMACIST' THEN
      v_predicate := 'is_soft_delete = 0 AND pharmacist_id = sec_util.staff_id_()';

    WHEN 'RECEPTIONIST' THEN
      v_predicate := 'is_soft_delete = 0' ;

    WHEN 'PATIENT' THEN
      v_predicate := 'is_soft_delete = 0 AND patient_id = sec_util.patient_id_()';

    ELSE
      v_predicate := '1=0';
  END CASE;
  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'PRESCRIPTIONS',
    policy_name     => 'PRESCRIPTIONS_S_RLS',
    function_schema => 'system',
    policy_function => 'FN_PRESCRIPTIONS_S_RLS',
    statement_types => 'SELECT',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'PRESCRIPTIONS',
    policy_name   => 'PRESCRIPTIONS_S_RLS'
  );
END;

--Restrict update operation on prescriptions table
CREATE OR REPLACE FUNCTION fn_prescriptions_U_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';

    WHEN 'DOCTOR' THEN
      v_predicate := 'is_soft_delete = 0 AND doctor_id = sec_util.staff_id_()';
      
    ELSE
      v_predicate := '1=0';
  END CASE;
  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'PRESCRIPTIONS',
    policy_name     => 'PRESCRIPTIONS_U_RLS',
    function_schema => 'system',
    policy_function => 'FN_PRESCRIPTIONS_U_RLS',
    statement_types => 'UPDATE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'PRESCRIPTIONS',
    policy_name   => 'PRESCRIPTIONS_U_RLS'
  );
END;

--Restrict delete operation on prescriptions table
CREATE OR REPLACE FUNCTION fn_prescriptions_D_rls (
  p_schema VARCHAR2,
  p_object VARCHAR2
) RETURN VARCHAR2
AS
  v_predicate VARCHAR2(4000);
BEGIN
  CASE sec_util.role_()
    WHEN 'ADMIN' THEN
      v_predicate := 'is_soft_delete = 0';

    ELSE
      v_predicate := '1=0';
  END CASE;
  RETURN v_predicate;
END;


BEGIN
  DBMS_RLS.ADD_POLICY(
    object_schema   => 'system',
    object_name     => 'PRESCRIPTIONS',
    policy_name     => 'PRESCRIPTIONS_D_RLS',
    function_schema => 'system',
    policy_function => 'FN_PRESCRIPTIONS_D_RLS',
    statement_types => 'DELETE',
    update_check    => TRUE
  );
END;

BEGIN
  DBMS_RLS.DROP_POLICY(
    object_schema => 'system',
    object_name   => 'PRESCRIPTIONS',
    policy_name   => 'PRESCRIPTIONS_D_RLS'
  );
END;