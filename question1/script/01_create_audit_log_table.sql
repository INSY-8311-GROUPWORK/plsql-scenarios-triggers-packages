-- Ensure you have the necessary privileges (CREATE TABLE)
CREATE TABLE access_violation_log (
    log_id              NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username            VARCHAR2(30)   NOT NULL,
    attempt_timestamp   TIMESTAMP      NOT NULL,
    action_type         VARCHAR2(10)   NOT NULL,
    table_name          VARCHAR2(30)   NOT NULL,
    row_identifier      VARCHAR2(100),  -- Stores ID of the record targeted
    error_message       VARCHAR2(4000)
);

-- Optional: Create index for faster reporting
CREATE INDEX idx_avl_user_time ON access_violation_log(username, attempt_timestamp);