-- Test function calls
SELECT 
    employee_id,
    first_name,
    basic_salary,
    hr_emp_mgmt_pkg.calculate_net_salary(employee_id) AS net_salary
FROM employees;
