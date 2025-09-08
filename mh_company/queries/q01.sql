SELECT 
    capital_range,
    company_count
FROM (
    SELECT 
        CASE 
            WHEN AuthorizedCapital <= 100000 THEN '<= 1L'
            WHEN AuthorizedCapital BETWEEN 100001 AND 1000000 THEN '1L to 10L'
            WHEN AuthorizedCapital BETWEEN 1000001 AND 10000000 THEN '10L to 1Cr'
            WHEN AuthorizedCapital BETWEEN 10000001 AND 100000000 THEN '1Cr to 10Cr'
            WHEN AuthorizedCapital > 100000000 THEN '> 10Cr'
            ELSE 'Unknown'
        END AS capital_range,
        COUNT(*) AS company_count
    FROM companies
    GROUP BY capital_range
) AS subquery
ORDER BY 
    CASE capital_range
        WHEN '<= 1L' THEN 1
        WHEN '1L to 10L' THEN 2
        WHEN '10L to 1Cr' THEN 3
        WHEN '1Cr to 10Cr' THEN 4
        WHEN '> 10Cr' THEN 5
        ELSE 6
    END;
         END;