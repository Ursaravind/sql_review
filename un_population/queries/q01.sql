--  India population over years - Bar Plot
SELECT country,year, population
FROM country_population
WHERE TRIM(LOWER(country)) = 'india'