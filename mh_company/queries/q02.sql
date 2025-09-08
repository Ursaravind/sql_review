-- Bar Plot of company registration by year
-- From the column, DATE_OF_REGISTRATION parse out the registration year. Using this data, plot a bar plot of the number of company registrations, vs. year.
SELECT
    extract(YEAR FROM companyRegistrationdate_date) AS registration_year,
    count(*) as company_count
FROM companies
WHERE companyregistrationdate_date IS NOT NULL
GROUP BY registration_year
ORDER BY registration_year;
