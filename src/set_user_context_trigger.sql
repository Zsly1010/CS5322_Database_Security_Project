CREATE OR REPLACE TRIGGER trg_set_user_context
AFTER LOGON ON DATABASE
DECLARE
    -- Variables to hold user details fetched from the database
    v_username       login.username%TYPE;
    v_user_type      login.user_type%TYPE;
    v_staff_id       login.staff_id%TYPE;
    v_patient_id     login.patient_id%TYPE;
    v_role           staff.role_type%TYPE;
    v_dept_id        staff.dept_id%TYPE;

    PROCEDURE log_error (p_username IN VARCHAR2, p_errmsg IN VARCHAR2) IS
        PRAGMA AUTONOMOUS_TRANSACTION;
    BEGIN
        INSERT INTO logon_errors(username, err_msg, err_time)
        VALUES(p_username, p_errmsg, SYSDATE);
        COMMIT; -- Commit the independent logging transaction
    END log_error;
BEGIN
    -- NOTE:
    -- Logon triggers in Oracle run *before* any Virtual Private Database (VPD)
    -- or Row-Level Security (RLS) policies are enforced.
    -- This is by design — it allows the trigger to freely query tables such as LOGIN or STAFF
    -- to set up the application context (via sec_ctx_pkg.set_ctx) before the
    -- VPD policies become active. Once the trigger finishes, the session context
    -- is established, and from that point onward, VPD policies will automatically
    -- use that context for access control.

    -- TODO: Check for system users and set to 'ADMIN' role?

    -- Determine the username to look up.
    -- In a multitenant database, common users are prefixed with C##.
    -- We strip this prefix to match the username stored in our login table.
    IF INSTR(USER, 'C##') = 1 THEN
        v_username := SUBSTR(USER, 4);
    ELSE
        v_username := USER;
    END IF;

    -- Find the user in our application's login table
    SELECT user_type, staff_id, patient_id
    INTO v_user_type, v_staff_id, v_patient_id
    FROM login
    WHERE LOWER(username) = LOWER(v_username);

    -- Set the context based on the user type
    IF v_user_type = 'staff' THEN
        -- If it's a staff member, get their role and department
        SELECT role_type, dept_id
        INTO v_role, v_dept_id
        FROM staff
        WHERE staff_id = v_staff_id;

        -- Set the detailed context for the staff member
        sec_ctx_pkg.set_ctx(
            p_staff_id   => v_staff_id,
            p_role       => v_role,
            p_dept_id    => v_dept_id,
            p_patient_id => NULL
        );

    ELSIF v_user_type = 'patient' THEN
        -- Set the simpler context for the patient
        sec_ctx_pkg.set_ctx(
            p_staff_id   => NULL,
            p_role       => 'PATIENT',
            p_dept_id    => NULL,
            p_patient_id => v_patient_id
        );
    END IF;

EXCEPTION
    -- If the SELECT fails, it means the user is not in our login table
    -- (e.g., SYS, SYSTEM, or another DB user). We simply do nothing.
    WHEN NO_DATA_FOUND THEN
        log_error(v_staff_id, 'NO_DATA_FOUND in logon trigger');
        log_error(v_role, 'v_role');
    WHEN OTHERS THEN
        log_error(v_username, 'OTHER ERROR: ' || SQLERRM);
END;