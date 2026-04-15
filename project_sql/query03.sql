/*
Úkol 3: Výpočet Year-over-Year (YoY) růstu HDP pro Česko
- Práce s časovou řadou pomocí Window funkce LAG(), která sahá pro hodnotu HDP do předchozího roku.
- Matematický výpočet procentuálního meziročního růstu přímo na úrovni databáze.
*/

SELECT 
    year,
    -- 1. Letošní HDP v miliardách
    ROUND(gdp_usd / 1000000000, 2) AS letosni_hdp_bln,
    
    -- 2. Loňské HDP v miliardách (pomocí funkce LAG)
    ROUND(LAG(gdp_usd) OVER (ORDER BY year) / 1000000000, 2) AS lonske_hdp_bln,
    
    -- 3. Výpočet meziročního růstu v %: (Letos - Loni) / Loni * 100
    ROUND(
        (gdp_usd - LAG(gdp_usd) OVER (ORDER BY year)) 
        / LAG(gdp_usd) OVER (ORDER BY year) * 100
    , 2) AS yoy_growth_pct
FROM 
    world_bank
WHERE 
    country_code = 'CZE' 
    AND gdp_usd IS NOT NULL
ORDER BY 
    year DESC;