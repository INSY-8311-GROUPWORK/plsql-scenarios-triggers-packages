SELECT 
    log_id,
    username,
    TO_CHAR(attempt_timestamp, 'DD-MON-YYYY HH24:MI:SS') AS attempt_time,
    action_type,
    table_name,
    row_identifier,
    error_message
FROM 
    access_violation_log
ORDER BY 
    attempt_timestamp DESC;

-- You should see entries for the failed INSERT, UPDATE, and DELETE attempts.