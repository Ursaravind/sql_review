-- creating the tables in un_db
\c un_db
CREATE TABLE country_population (
    country VARCHAR(100),
    year YEAR,
    population BIGINT
);


\copy country_population FROM '/home/aravindkumar/Desktop/UN_Population/data/country_pop.csv' WITH (FORMAT CSV, HEADER TRUE);
ALTER TABLE country_population OWNER TO aravind_kumar ;