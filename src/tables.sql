--Business Tables 
CREATE TABLE login (
  id             NUMBER PRIMARY KEY,
  username       VARCHAR2(50) UNIQUE NOT NULL,
  password_hash  VARCHAR2(255) NOT NULL,
  hash_salt      VARCHAR2(255) NOT NULL,
  user_type      VARCHAR2(20) NOT NULL,  -- staff or patient
  staff_id       NUMBER UNIQUE, -- Enforces one-to-one relationship for staff
  patient_id     NUMBER UNIQUE, -- Enforces one-to-one relationship for patients
  is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL
);

-- Logon trigger
CREATE TABLE logon_errors (
    username VARCHAR2(50),
    err_msg  VARCHAR2(4000),
    err_time DATE
);

CREATE TABLE department (
  dept_id       NUMBER PRIMARY KEY,
  dept_name     VARCHAR2(100) NOT NULL,
  dept_head_id  NUMBER,
  address      VARCHAR2(200),
  phone         VARCHAR2(20),
  budget        NUMBER(12,2),
  is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL
);

CREATE TABLE staff (
    staff_id NUMBER PRIMARY KEY,
    username VARCHAR2(50) UNIQUE NOT NULL,
    email VARCHAR2(100),
    phone VARCHAR2(20),
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    role_type VARCHAR2(20) NOT NULL,
    dept_id NUMBER,
    hire_date DATE,
    specialty VARCHAR2(500),
    salary NUMBER(10,2),
    is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL
);

CREATE TABLE patients (
    patient_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR2(10),
    phone VARCHAR2(20),
    email VARCHAR2(100),
    address VARCHAR2(500),
    emergency_contact_phone VARCHAR2(20),
    insurance_number VARCHAR2(50),
    blood_type VARCHAR2(5),
    allergies CLOB,
    chronic_conditions CLOB,
    family_history CLOB,
    social_security_number VARCHAR2(20),
    is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL,
    dept_id NUMBER,
    primary_doctor_id NUMBER
);

CREATE TABLE medical_records (
    record_id NUMBER PRIMARY KEY,
    patient_id NUMBER NOT NULL,
    doctor_id NUMBER NOT NULL,
    pharmacist_id NUMBER NOT NULL,
    visit_date DATE NOT NULL,
    chief_complaint VARCHAR2(1000),
    present_illness CLOB,
    physical_examination CLOB,
    vital_signs VARCHAR2(500),
    diagnosis VARCHAR2(500),
    treatment_plan CLOB,
    medication_prescribed CLOB,
    follow_up_instructions CLOB,
    doctor_notes CLOB,
    cost_amount NUMBER(10,2),
    is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL,
    dept_id NUMBER
);

CREATE TABLE lab_tests (
    test_id NUMBER PRIMARY KEY,
    patient_id NUMBER NOT NULL,
    doctor_id NUMBER NOT NULL,
    lab_tech_id NUMBER NOT NULL,
    dept_id NUMBER NOT NULL,
    test_name VARCHAR2(200) NOT NULL,
    specimen_type VARCHAR2(50),
    collection_date DATE,
    received_date DATE,
    test_date DATE,
    report_date DATE,
    result_value VARCHAR2(1000),
    reference_range VARCHAR2(200),
    abnormal_flag VARCHAR2(20),
    technician_notes VARCHAR2(1000),
    doctor_interpretation CLOB,
    status VARCHAR2(20) DEFAULT 'ORDERED',
    cost_amount NUMBER(8,2),
    is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL
);

CREATE TABLE prescriptions (
    prescription_id NUMBER PRIMARY KEY,
    patient_id NUMBER NOT NULL,
    doctor_id NUMBER NOT NULL,
    dept_id NUMBER NOT NULL,
    prescription_date DATE NOT NULL,
    diagnosis_description VARCHAR2(500),
    total_amount NUMBER(10,2),
    status VARCHAR2(20) DEFAULT 'ACTIVE',
    valid_until DATE,
    pharmacist_id NUMBER,
    dispensed_date DATE,
    dispensing_notes VARCHAR2(1000),
    drug_interaction_check VARCHAR2(20) DEFAULT 'PENDING',
    allergy_check VARCHAR2(20) DEFAULT 'PENDING',
    is_soft_delete NUMBER(1,0) DEFAULT 0 NOT NULL
);
