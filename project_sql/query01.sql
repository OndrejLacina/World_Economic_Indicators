/*
Úkol 1: Report očekávané délky života (CZE a SVK, 2010-2020)
- Ukázka řešení "špinavých dat" při spojování tabulek (JOIN) pomocí funkce REPLACE() v klauzuli ON.
- Dynamické propsání proměnné (rok) do textového výstupu pomocí kombinace REPLACE() a CAST().
*/

SELECT
    hdi.country,
    hdi.year,
    hdi.value,
    REPLACE(id.description, 'xxxx', CAST(hdi.year AS VARCHAR)) AS dynamic_description
FROM
    hdi
INNER JOIN
    indicators_dictionary AS id 
    ON hdi.indicator = REPLACE(id.field_code, '_xxxx', '')
WHERE
    hdi.iso3 IN ('CZE', 'SVK') AND
    hdi.year BETWEEN 2010 AND 2020 AND
    hdi.indicator = 'le'
ORDER BY
    hdi.country DESC,
    hdi.year DESC;