BEGIN
    INSERT INTO employees VALUES (101, 'Alice', 'Uwase', 1500000, SYSDATE);
    INSERT INTO employees VALUES (102, 'Bob', 'Kayondo', 1200000, SYSDATE);
    COMMIT;
END;
/