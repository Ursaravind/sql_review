-- Company registration in the year 2015 by the district.
-- The district can be found by zip code. This resource has that data. Before you start on this problem please make a CSV of zip code vs. district.

SELECT zip.district,
       COUNT(*) AS registration_count
FROM companies c 
JOIN zip_codes zip ON REGEXP_REPLACE(c.Registered_Office_Address, '.*?(\d{6})(?:-India|$)', '\1')::INTEGER = zip.pincode
WHERE EXTRACT(YEAR FROM c.CompanyRegistrationdate_date) = 2015
GROUP BY zip.district
ORDER BY registration_count DESC;