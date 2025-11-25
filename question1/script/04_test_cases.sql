-- TEST 1: Attempt INSERT on a Weekend (if today is Sat/Sun, or adjust trigger)
INSERT INTO student_records VALUES (1, 'Alice', 'A');
-- EXPECTED: ORA-20001: Access denied. Users cannot access data on Sabbath...

-- TEST 2: Attempt UPDATE outside working hours (e.g., 7 AM or 6 PM)
UPDATE student_records SET grade = 'B' WHERE student_id = 1;
-- EXPECTED: ORA-20002: Access denied. System access is allowed only...

-- TEST 3: Valid operation (Monday 10 AM) - Should succeed silently
INSERT INTO student_records VALUES (2, 'Bob', 'B');
-- EXPECTED: 1 row created.

-- TEST 4: Attempt DELETE on Sunday
DELETE FROM student_records WHERE student_id = 2;
-- EXPECTED: ORA-20001: Access denied...