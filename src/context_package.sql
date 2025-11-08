CREATE OR REPLACE CONTEXT app_ctx USING sec_ctx_pkg;

CREATE OR REPLACE PACKAGE sec_ctx_pkg AS
  PROCEDURE set_ctx(p_staff_id NUMBER, p_role VARCHAR2, p_dept_id NUMBER, p_patient_id NUMBER);
END;
/

CREATE OR REPLACE PACKAGE BODY sec_ctx_pkg AS
  PROCEDURE set_ctx(p_staff_id NUMBER, p_role VARCHAR2, p_dept_id NUMBER, p_patient_id NUMBER) IS
  BEGIN
    DBMS_SESSION.SET_CONTEXT('APP_CTX','APP_ROLE', p_role);
    DBMS_SESSION.SET_CONTEXT('APP_CTX','APP_STAFF_ID', p_staff_id);
    DBMS_SESSION.SET_CONTEXT('APP_CTX','APP_DEPT_ID', p_dept_id);
    DBMS_SESSION.SET_CONTEXT('APP_CTX','APP_PATIENT_ID', p_patient_id);
  END;
END;
/