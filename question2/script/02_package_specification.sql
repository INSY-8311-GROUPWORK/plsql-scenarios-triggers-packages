-- ============================================================
-- PACKAGE SPECIFICATION
-- Demonstrates AUTHID DEFINER rights
-- ============================================================

CREATE OR REPLACE PACKAGE hr_emp_mgmt_pkg
AUTHID DEFINER  -- Package runs with privileges of its owner (HR_ADMIN)
IS
    -- Function: Calculate RSSB contribution (3% of basic salary)
    FUNCTION calculate_rssb_contribution(
        p_employee_id IN NUMBER,
        p_salary      IN NUMBER
    ) RETURN NUMBER;
    
    -- Function: Calculate net salary after RSSB deduction
    FUNCTION calculate_net_salary(
        p_employee_id IN NUMBER
    ) RETURN NUMBER;
    
    -- Procedure: Dynamic SQL operation to update salary
    PROCEDURE update_employee_salary(
        p_employee_id IN NUMBER,
        p_new_salary  IN NUMBER
    );

END hr_emp_mgmt_pkg;
/