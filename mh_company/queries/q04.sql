-- Plot a Grouped Bar Plot by aggregating registration counts over ...
-- Year of registration
-- Principal Business Activity
-- Plot only top 5 Prinicipal Business Activity for last 10 years

WITH top_activities AS (
    SELECT CompanyIndustrialClassification
    FROM companies
    WHERE EXTRACT(YEAR FROM CompanyRegistrationdate_date) >= 2015
    GROUP BY CompanyIndustrialClassification
    ORDER BY COUNT(*) DESC
    LIMIT 5
)
SELECT 
    EXTRACT(YEAR FROM comp.CompanyRegistrationdate_date)::INTEGER AS reg_year,
    comp.CompanyIndustrialClassification,
    COUNT(*) AS registrations_count
FROM companies comp
JOIN top_activities t 
  ON comp.CompanyIndustrialClassification = t.CompanyIndustrialClassification
WHERE EXTRACT(YEAR FROM comp.CompanyRegistrationdate_date) >= 2015
GROUP BY reg_year, comp.CompanyIndustrialClassification
ORDER BY reg_year, registrations_count DESC;

