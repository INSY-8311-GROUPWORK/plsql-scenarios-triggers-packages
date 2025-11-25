CREATE OR REPLACE PROCEDURE log_access_violation (
    p_username     IN VARCHAR2,
    p_action_type  IN VARCHAR2,
    p_table_name   IN VARCHAR2,
    p_row_id       IN VARCHAR2,
    p_error_msg    IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION; -- Key: logs persist even if main transaction fails
BEGIN
    INSERT INTO access_violation_log (
        username, attempt_timestamp, action_type, table_name, row_identifier, error_message
    ) VALUES (
        p_username, SYSTIMESTAMP, p_action_type, p_table_name, p_row_id, p_error_msg
    );
    COMMIT; -- Commit within this autonomous scope
EXCEPTION
    WHEN OTHERS THEN
        -- Don't let a logging failure hide the security violation
        NULL; -- In production, you might use UTL_FILE to write to OS log
END;
/