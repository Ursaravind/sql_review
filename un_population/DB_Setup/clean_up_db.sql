
-- Terminating any activity connections to the database
SELECT pg_terminate_backend(pg_stat_activity.pid)
FROM pg_stat_activity
WHERE pg_stat_activity.datname = 'un_db' AND pid <> pg_backend_pid();
-- Droping the data base if exits
DROP DATABASE IF EXISTS un_db
--Dropping the user if it exist
DROP 