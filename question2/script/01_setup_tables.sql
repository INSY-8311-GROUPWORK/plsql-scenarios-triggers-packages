CREATE TABLE employees (
    employee_id   NUMBER PRIMARY KEY,
    first_name    VARCHAR2(50) NOT NULL,
    last_name     VARCHAR2(50) NOT NULL,
    basic_salary  NUMBER(10,2) NOT NULL,
    hire_date     DATE DEFAULT SYSDATE
);