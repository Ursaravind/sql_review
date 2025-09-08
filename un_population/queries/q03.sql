--  Over the years, TOTAL population of SAARC countries
SELECT year,
       SUM(population) AS "SAARC Countries Total Population"
FROM country_population
WHERE TRIM(LOWER(country)) IN (
    'afghanistan', 'bangladesh', 'bhutan', 'india',
    'maldives', 'nepal', 'pakistan', 'sri lanka'
)
GROUP BY year
ORDER BY year;
