-- creation of database
CREATE ROLE un_user WITH LOGIN PASSWORD 'aravind@2003';
CREATE DATABASE un_db;
ALTER DATABASE un_db OWNER TO aravind_kumar;
GRANT ALL PRIVILEGES ON DATABASE un_db TO un_user ;

