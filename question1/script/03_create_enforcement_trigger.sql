-- Now, the security trigger
CREATE OR REPLACE TRIGGER trg_student_records_access
BEFORE INSERT OR UPDATE OR DELETE ON student_records
FOR EACH ROW
DECLARE
    v_day_name    VARCHAR2(3);
    v_hour        NUMBER(2);
    v_action      VARCHAR2(10);
    v_row_id      VARCHAR2(100);
    v_error_msg   VARCHAR2(4000);
BEGIN
    -- Get current day (e.g., 'MON', 'SAT') and hour in 24h format
    -- NLS_DATE_LANGUAGE ensures consistency across all databases
    v_day_name := UPPER(TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH'));
    v_hour     := TO_NUMBER(TO_CHAR(SYSDATE, 'HH24'));

    -- Capture action type and row identifier for logging
    IF INSERTING THEN
        v_action := 'INSERT';
        v_row_id := 'NEW_ID=' || :NEW.student_id;
    ELSIF UPDATING THEN
        v_action := 'UPDATE';
        v_row_id := 'ID=' || :OLD.student_id;
    ELSIF DELETING THEN
        v_action := 'DELETE';
        v_row_id := 'ID=' || :OLD.student_id;
    END IF;

    -- BUSINESS RULE 1: Block Sabbath & Sunday ('SAT', 'SUN')
    IF v_day_name IN ('SAT', 'SUN') THEN
        v_error_msg := 'Sabbath/Weekend violation on ' || v_day_name;
        log_access_violation(USER, v_action, 'STUDENT_RECORDS', v_row_id, v_error_msg);
        RAISE_APPLICATION_ERROR(-20001, 'Access denied. Users cannot access data on Sabbath (Saturday and Sunday).');
    END IF;

    -- BUSINESS RULE 2: Block access outside 8:00 AM to 5:00 PM on weekdays
    -- This check only runs if it's a weekday (Mon-Fri)
    IF v_hour < 8 OR v_hour >= 17 THEN
        v_error_msg := 'After-hours violation at ' || v_hour || ':00 on ' || v_day_name;
        log_access_violation(USER, v_action, 'STUDENT_RECORDS', v_row_id, v_error_msg);
        RAISE_APPLICATION_ERROR(-20002, 'Access denied. System access is allowed only between 8:00 AM and 5:00 PM on weekdays.');
    END IF;

    -- If we reach here, the action is allowed. The trigger completes silently.
END;
/