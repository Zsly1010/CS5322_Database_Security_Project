--These triggers are used to generate row data's sec_mac_label automatically without specification.

--Trigger for automatically generating labels for the patients table
CREATE OR REPLACE TRIGGER appuser.auto_patient_label_gen
    BEFORE INSERT ON appuser.patients
    FOR EACH ROW
DECLARE
    v_comp VARCHAR2(100);
    v_label VARCHAR2(100);
    v_level VARCHAR2(50);
BEGIN
    IF :NEW.vip_flag = 1 THEN
        v_level := 'HIGHLY_SENSITIVE';
    ELSE
        v_level := 'CONFIDENTIAL';
    END IF;
    
    BEGIN
        SELECT UPPER(dept_name) 
        INTO v_comp
        FROM appuser.department 
        WHERE dept_id = :NEW.dept_id;
    END;
    
    v_label := v_level||':'||v_comp;
    
    :NEW.sec_mac_label := CHAR_TO_LABEL('PDB_MAC', v_label);
END;
/
--Trigger for automatically generating labels for the medical_records table
CREATE OR REPLACE TRIGGER appuser.auto_medical_records_label_gen
    BEFORE INSERT ON appuser.medical_records
    FOR EACH ROW
DECLARE
    v_comp VARCHAR2(100);
    v_label VARCHAR2(100);
    v_level VARCHAR2(50);
    v_flag NUMBER(1);
BEGIN
    BEGIN
        select vip_flag 
        into v_flag from appuser.patients 
        where patient_id = :NEW.patient_id;
    Exception
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Error: This PATIENT_ID does not exist');
    END;
    
    IF v_flag = 1 THEN
        v_level := 'HIGHLY_SENSITIVE';
    ELSE
        v_level := 'SENSITIVE';
    END IF;
    
    BEGIN
        SELECT UPPER(dept_name) 
        INTO v_comp
        FROM appuser.department 
        WHERE dept_id = :NEW.dept_id;
    END;
    
    v_label := v_level||':'||v_comp;
    
    :NEW.sec_mac_label := CHAR_TO_LABEL('PDB_MAC', v_label);
END;
/

--Trigger for automatically generating labels for the lab_tests table
CREATE OR REPLACE TRIGGER appuser.auto_lab_tests_label_gen
    BEFORE INSERT ON appuser.lab_tests
    FOR EACH ROW
DECLARE
    v_comp VARCHAR2(100);
    v_label VARCHAR2(100);
    v_level VARCHAR2(50);
    v_flag NUMBER(1);
BEGIN
    BEGIN
        select vip_flag 
        into v_flag from appuser.patients 
        where patient_id = :NEW.patient_id;
    Exception
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Error: This PATIENT_ID does not exist');
    END;
    
    IF v_flag = 1 OR :NEW.TEST_NAME = 'HIV' THEN
        v_level := 'HIGHLY_SENSITIVE';
    ELSE
        v_level := 'SENSITIVE';
    END IF;
    
    v_comp := 'LAB';
    
    v_label := v_level||':'||v_comp;
    
    :NEW.sec_mac_label := CHAR_TO_LABEL('PDB_MAC', v_label);
END;
/

--Trigger for automatically generating labels for the prescriptions table
CREATE OR REPLACE TRIGGER appuser.auto_prescriptions_label_gen
    BEFORE INSERT ON appuser.prescriptions
    FOR EACH ROW
DECLARE
    v_comp VARCHAR2(100);
    v_label VARCHAR2(100);
    v_level VARCHAR2(50);
    v_flag NUMBER(1);
BEGIN
    BEGIN
        select vip_flag 
        into v_flag from appuser.patients 
        where patient_id = :NEW.patient_id;
    Exception
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Error: This PATIENT_ID does not exist');
    END;
    
    IF v_flag = 1 THEN
        v_level := 'HIGHLY_SENSITIVE';
    ELSE
        v_level := 'SENSITIVE';
    END IF;
    
    v_comp := 'PHARMACY';
    
    v_label := v_level||':'||v_comp;
    
    :NEW.sec_mac_label := CHAR_TO_LABEL('PDB_MAC', v_label);
END;
/

commit;

