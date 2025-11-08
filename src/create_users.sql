--May not need to use 'C##' prefix to create non-public users

-- Create staff users
-- Admin
CREATE USER C##admin_001 IDENTIFIED BY admin123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##admin_001;  -- required to connect to the database
GRANT C##ADMIN TO C##admin_001;

-- Doctors
CREATE USER C##dr_zhang IDENTIFIED BY doctor123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##dr_zhang;
GRANT C##DOCTOR TO C##dr_zhang;

CREATE USER C##dr_li IDENTIFIED BY doctor123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##dr_li;
GRANT C##DOCTOR TO C##dr_li;

-- Nurse
CREATE USER C##nurse_li IDENTIFIED BY nurse123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##nurse_li;
GRANT C##NURSE TO C##nurse_li;

-- Lab Technician
CREATE USER C##lab_wang IDENTIFIED BY lab123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##lab_wang;
GRANT C##LAB_TECH TO C##lab_wang;

-- Pharmacist
CREATE USER C##pharma_chen IDENTIFIED BY pharma123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##pharma_chen;
GRANT C##PHARMACIST TO C##pharma_chen;

-- Create patient users
-- User for patient Smith (ID 601)
CREATE USER C##p_smith_601 IDENTIFIED BY patient123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##p_smith_601;
GRANT C##PATIENT TO C##p_smith_601;

-- User for patient Johnson (ID 602)
CREATE USER C##p_johnson_602 IDENTIFIED BY patient123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##p_johnson_602;
GRANT C##PATIENT TO C##p_johnson_602;

-- User for patient Brown (ID 603)
CREATE USER C##p_brown_603 IDENTIFIED BY patient123 DEFAULT TABLESPACE users TEMPORARY TABLESPACE temp;
GRANT CREATE SESSION TO C##p_brown_603;
GRANT C##PATIENT TO C##p_brown_603;
