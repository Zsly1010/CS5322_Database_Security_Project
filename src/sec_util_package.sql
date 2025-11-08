CREATE OR REPLACE PACKAGE sec_util AS
  FUNCTION role_ RETURN VARCHAR2;
  FUNCTION staff_id_ RETURN NUMBER;
  FUNCTION dept_id_ RETURN NUMBER;
  FUNCTION patient_id_ RETURN NUMBER;

  -- Business logic
  FUNCTION is_my_patient_by_primary(p_patient_id NUMBER) RETURN NUMBER;  -- DOCTOR: primary_doctor_id = me
  FUNCTION patient_in_my_dept(p_patient_id NUMBER) RETURN NUMBER;        -- Through medical_records.dept_id
  FUNCTION i_participated_as_pharmacist(p_patient_id NUMBER) RETURN NUMBER;
  FUNCTION i_participated_as_labtech(p_patient_id NUMBER) RETURN NUMBER;
END;
/

CREATE OR REPLACE PACKAGE BODY sec_util AS
  FUNCTION role_ RETURN VARCHAR2 IS
  BEGIN
    RETURN SYS_CONTEXT('APP_CTX','APP_ROLE');
  END;

  FUNCTION staff_id_ RETURN NUMBER IS
  BEGIN
    RETURN TO_NUMBER(NVL(SYS_CONTEXT('APP_CTX','APP_STAFF_ID'),'0'));
  END;

  FUNCTION dept_id_ RETURN NUMBER IS
  BEGIN
    RETURN TO_NUMBER(NVL(SYS_CONTEXT('APP_CTX','APP_DEPT_ID'),'0'));
  END;

  FUNCTION patient_id_ RETURN NUMBER IS
  BEGIN
    RETURN TO_NUMBER(NVL(SYS_CONTEXT('APP_CTX','APP_PATIENT_ID'),'0'));
  END;

  FUNCTION is_my_patient_by_primary(p_patient_id NUMBER) RETURN NUMBER IS
    v_cnt NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_cnt
    FROM patients p
    WHERE p.patient_id = p_patient_id
      AND p.primary_doctor_id = staff_id_()
      AND p.is_soft_delete = 0;
    RETURN CASE WHEN v_cnt>0 THEN 1 ELSE 0 END;
  END;

  FUNCTION patient_in_my_dept(p_patient_id NUMBER) RETURN NUMBER IS
    v_cnt NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_cnt
    FROM medical_records mr
    WHERE mr.patient_id = p_patient_id
      AND mr.dept_id   = dept_id_()
      AND mr.is_soft_delete = 0;
    RETURN CASE WHEN v_cnt>0 THEN 1 ELSE 0 END;
  END;

  FUNCTION i_participated_as_pharmacist(p_patient_id NUMBER) RETURN NUMBER IS
    v_cnt NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_cnt
    FROM prescriptions pr
    WHERE pr.patient_id = p_patient_id
      AND pr.pharmacist_id = staff_id_()
      AND pr.is_soft_delete = 0;
    RETURN CASE WHEN v_cnt>0 THEN 1 ELSE 0 END;
  END;

  FUNCTION i_participated_as_labtech(p_patient_id NUMBER) RETURN NUMBER IS
    v_cnt NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_cnt
    FROM lab_tests lt
    WHERE lt.patient_id = p_patient_id
      AND lt.lab_tech_id = staff_id_()
      AND lt.is_soft_delete = 0;
    RETURN CASE WHEN v_cnt>0 THEN 1 ELSE 0 END;
  END;
END;
/