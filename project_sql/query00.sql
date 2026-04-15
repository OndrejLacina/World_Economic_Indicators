/*
Cvičný dotaz: Datová validace (Sanity Check) a Složený klíč
- Porovnání hodnot očekávané délky života ze dvou různých zdrojů (World Bank vs. OSN/HDI).
- Praktická ukázka složeného klíče (Composite Key) v JOINu: spojení přes zemi AND rok, aby nevznikl nechtěný kartézský součin (Cross Join).
*/

SELECT 
    wb.country_code,
    wb.year,
    wb.life_expectancy AS wb_le,
    hdi.value AS hdi_le
FROM 
    world_bank AS wb
INNER JOIN
    hdi
        ON
            hdi.iso3 = wb.country_code
            AND hdi.year = wb.year
WHERE 
    wb.country_code IN ('CZE') AND
    hdi.indicator = 'le' 
ORDER BY
    wb.year DESC