/*
Úkol 2: Průřezový report HDP a srovnání s regionem
- Využití analytické Window funkce (OVER PARTITION BY) k výpočtu regionálního průměru bez nutnosti použít GROUP BY.
- Ošetření NULL hodnot a zaokrouhlení absolutních čísel na miliardy USD pro lepší čitelnost reportu.
*/

SELECT
    country_code || '-' || CAST(year AS VARCHAR) AS country_year,
    country_name,
    region,
    ROUND(gdp_usd / 1000000000, 0) AS gdp_bln_usd,
    ROUND(AVG(gdp_usd) OVER (PARTITION BY region, year) / 1000000000, 0) AS avg_in_region_bln
FROM
    world_bank
WHERE
    gdp_usd IS NOT NULL
ORDER BY
    gdp_usd DESC