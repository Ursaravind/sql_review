\c mh_db
mh_db=# CREATE TABLE companies (
    CIN VARCHAR(21),
    CompanyName VARCHAR(255),
    CompanyROCcode VARCHAR(50),
    CompanyCategory VARCHAR(50),
    CompanySubCategory VARCHAR(50),
    CompanyClass VARCHAR(50),
    AuthorizedCapital NUMERIC,
    PaidupCapital NUMERIC,
    CompanyRegistrationdate_date DATE,
    Registered_Office_Address TEXT,
    Listingstatus VARCHAR(20),
    CompanyStatus VARCHAR(50),
    CompanyStateCode VARCHAR(50),
    CompanyIndian_Foreign VARCHAR(20),
    nic_code VARCHAR(10),
    CompanyIndustrialClassification VARCHAR(100)
);


mh_db=# \copy companies FROM '/home/aravindkumar/Desktop/Company_Maharastra/data/dataset.csv' WITH (FORMAT CSV, HEADER TRUE);
ALTER TABLE companies OWNER TO aravind_kumar ;


mh_db=# CREATE TABLE zip_codes(
    city TEXT,
    pincode INTEGER,
    district VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
    );