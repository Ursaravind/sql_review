-- For the year 2014. Bar Chart of population of ASEAN countries
SELECT country,population
FROM country_population
WHERE year = 2014 AND country in ('Indonesia', 'Malaysia', 'Philippines', 'Singapore', 'Thailand',
    'Vietnam', 'Brunei Darussalam', 'Cambodia', 'Lao PDR', 'Myanmar') 