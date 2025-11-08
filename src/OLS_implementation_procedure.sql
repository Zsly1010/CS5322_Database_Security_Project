--Auxiliary query statements
select * from dba_sa_labels where policy_name = 'PDB_MAC';
SELECT * FROM dba_sa_table_policies;
SELECT * FROM DBA_SA_COMPARTMENTS WHERE POLICY_NAME = 'PDB_MAC' ORDER BY COMP_NUM;        
SELECT * FROM dba_sa_users;
SELECT * FROM dba_sa_user_privs;
SELECT * FROM dba_users;
SELECT * FROM USER_SA_SESSION WHERE POLICY_NAME = 'PDB_MAC';
SELECT LBACSYS.SA_SESSION.LABEL('PDB_MAC') FROM DUAL;

--Table quick look ups
select * from patients;
select * from prescriptions;
select * from lab_tests;
select * from medical_records;
select * from login;
select * from staff;
select * from department;


--Applying OLS policy to tables
BEGIN
  SA_POLICY_ADMIN.APPLY_TABLE_POLICY(
    policy_name   => 'PDB_MAC',
    schema_name   => 'APPUSER',
    table_name    => 'PRESCRIPTIONS',
    table_options => 'READ_CONTROL,WRITE_CONTROL,CHECK_CONTROL,LABEL_DEFAULT'
  );
END;

--Remove OLS from the table
BEGIN LBACSYS.LBAC_POLICY_ADMIN.REMOVE_TABLE_POLICY('PDB_MAC','APPUSER','PRESCRIPTIONS'); END;

--Update the sec_mac_label in the table (combining level and compartment).
update medical_records set sec_mac_label = CHAR_TO_LABEL('PDB_MAC', 'CONFIDENTIAL:CARDIOLOGY') WHERE doctor_id = 201;        

--Create a user
INSERT INTO login (id, username, password_hash, hash_salt, user_type, staff_id, patient_id, is_soft_delete) VALUES
(12, 'nurse_vip', 'hashed_password_placeholder', 'salt_placeholder', 'staff', 302, NULL, 0);        
INSERT INTO staff (staff_id, username, first_name, last_name, role_type, is_soft_delete)
VALUES (302, 'nurse_vip', 'xxx', 'vipnurse', 'NURSE', 0);
GRANT CREATE SESSION TO nurse_vip;        
GRANT NURSE to nurse_vip;        

--Grant users with CRUD operation on tables
GRANT CONNECT, RESOURCE TO nurse_vip;
GRANT SELECT, INSERT, UPDATE, DELETE ON appuser.prescriptions TO dr_li, dr_zhang, pharma_chen, p_smith_601, recep_he, nurse_li, recep_vip, nurse_vip, admin_001;

GRANT SELECT, INSERT, UPDATE, DELETE ON appuser.medical_records TO dr_li, dr_zhang, pharma_chen, p_smith_601, recep_he, nurse_li, recep_vip, nurse_vip, admin_001;

GRANT SELECT, INSERT, UPDATE, DELETE ON appuser.lab_tests TO dr_li, dr_zhang, lab_wang, p_smith_601, nurse_li, nurse_vip, admin_001;        

GRANT SELECT, INSERT, UPDATE, DELETE ON APPUSER.patients TO dr_li, dr_zhang, lab_wang, pharma_chen, p_smith_601, recep_he, nurse_li, recep_vip, nurse_vip, admin_001;

--Add levels and compartments to the user
BEGIN
  LBACSYS.SA_USER_ADMIN.SET_LEVELS(
    policy_name => 'PDB_MAC',
    user_name   => 'nurse_vip',
    min_level   => 'SENSITIVE',
    def_level   => 'SENSITIVE',
    max_level   => 'HIGHLY_SENSITIVE'
  );
END;


BEGIN
 SA_USER_ADMIN.SET_COMPARTMENTS (
  policy_name   => 'PDB_MAC',
  user_name     => 'nurse_vip', 
  read_comps    => 'CARDIOLOGY,PHARMACY,LAB',
  write_comps   => 'CARDIOLOGY,PHARMACY,LAB',
  def_comps     => 'CARDIOLOGY,PHARMACY,LAB',
  row_comps     => 'CARDIOLOGY,PHARMACY,LAB');
END;

--Switching user levels
BEGIN
  LBACSYS.SA_SESSION.SET_LABEL(
    policy_name => 'PDB_MAC',
    label       => 'HIGHLY_SENSITIVE:CARDIOLOGY, PEDIATRICS, PHARMACY'
  );
END;

--Enable label
BEGIN
  LBACSYS.SA_LABEL_ADMIN.ALTER_LABEL (
   policy_name       => 'PDB_MAC',
   label_tag         => 1000000101,
   new_data_label    => TRUE);
END;
/

--Test area
update prescriptions set dept_id = 20 where patient_id = 603;

insert into lab_tests (test_id, patient_id, doctor_id, lab_tech_id, dept_id, test_name, specimen_type, collection_date, test_date, result_value, report_date, reference_range, abnormal_flag, technician_notes, doctor_interpretation, status, cost_amount, is_soft_delete, sec_mac_label)
values (803, 604, 201, 401, 10, 'HIV_TEST', 'PLASMA', DATE '2025-09-26', DATE '2025-09-27', 'HIV-1 RNA: 120,500 copies/mL (5.08 log10)', DATE '2025-10-05', 'Not detected (<20 copies/mL)', 'ABNORMAL', 'Specimen centrifuged; no hemolysis. Internal controls passed.', 'Positive HIV-1 viral load indicating active infection; initiate integrase-inhibitor-based ART; baseline CD4 count and resistance genotype recommended.', 
'REPORTED', 1000, 0, CHAR_TO_LABEL('PDB_MAC', 'HIGHLY_SENSITIVE:CARDIOLOGY,LAB'));

delete from lab_tests where test_name = 'HIV_TEST';

ALTER TABLE patients ADD vip_flag NUMBER(1);
UPDATE patients SET vip_flag = 0;
ALTER TABLE patients MODIFY vip_flag NUMBER DEFAULT 0 NOT NULL;
