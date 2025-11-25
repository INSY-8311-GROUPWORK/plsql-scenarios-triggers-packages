-- Test procedure call
BEGIN
    hr_emp_mgmt_pkg.update_employee_salary(101, 1650000);
END;
/