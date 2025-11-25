-- ============================================================
-- PACKAGE BODY
-- Implements functions, dynamic procedure, and security context
-- ============================================================
CREATE OR REPLACE PACKAGE BODY hr_emp_mgmt_pkg
IS
    c_rssb_rate CONSTANT NUMBER := 0.03;
    
    FUNCTION calculate_rssb_contribution(
        p_employee_id IN NUMBER,
        p_salary      IN NUMBER
    ) RETURN NUMBER
    IS
    BEGIN
        RETURN p_salary * c_rssb_rate;
    END calculate_rssb_contribution;
    
    FUNCTION calculate_net_salary(
        p_employee_id IN NUMBER
    ) RETURN NUMBER
    IS
        v_basic_salary      NUMBER;
        v_rssb_contribution NUMBER;
    BEGIN
        SELECT basic_salary INTO v_basic_salary
        FROM employees
        WHERE employee_id = p_employee_id;
        
        v_rssb_contribution := calculate_rssb_contribution(
            p_employee_id, 
            v_basic_salary
        );
        
        RETURN v_basic_salary - v_rssb_contribution;
        
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END calculate_net_salary;
    
    PROCEDURE update_employee_salary(
        p_employee_id IN NUMBER,
        p_new_salary  IN NUMBER
    )
    IS
        v_sql_stmt VARCHAR2(500);
        
        -- FIXED: Use SYS_CONTEXT for backward compatibility
        v_session_user VARCHAR2(30) := SYS_CONTEXT('USERENV', 'CURRENT_USER');
        v_package_user VARCHAR2(30) := USER;
    BEGIN
        v_sql_stmt := 'UPDATE employees 
                       SET basic_salary = :salary 
                       WHERE employee_id = :emp_id';
        
        EXECUTE IMMEDIATE v_sql_stmt 
            USING p_new_salary, p_employee_id;
        
        INSERT INTO hr_audit_log (
            log_id, table_name, operation, record_id, 
            user_name, package_owner
        ) VALUES (
            hr_audit_seq.NEXTVAL,
            'EMPLOYEES',
            'SALARY_UPDATE: ID=' || p_employee_id,
            TO_CHAR(p_employee_id),
            v_session_user,    -- Actual session user
            v_package_user     -- Package owner (DEFINER)
        );
        
        COMMIT;
        
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20003, 'Update failed: ' || SQLERRM);
    END update_employee_salary;
    
END hr_emp_mgmt_pkg;
/