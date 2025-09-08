$ sudo -i -u postgres

CREATE ROLE mh_user WITH LOGIN PASSWORD 'aravind@2003';
CREATE DATABASE mh_db;
ALTER DATABASE un_db OWNER TO aravind_kumar;
GRANT ALL PRIVILEGES ON DATABASE mh_db TO mh_user ;

