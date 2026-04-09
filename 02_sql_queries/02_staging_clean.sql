-- Monthly Average Prices For Gasoline And Fuel Oil Table
CREATE TABLE stg_monthly_avg_fuel_prices_1 AS 
    SELECT "REF_DATE", "GEO", "Type of fuel", "VALUE" 
    FROM monthly_average_prices_gasoline_and_fuel_oil;

ALTER TABLE stg_monthly_avg_fuel_prices_1 RENAME COLUMN "REF_DATE" TO date;
ALTER TABLE stg_monthly_avg_fuel_prices_1 ALTER COLUMN date TYPE DATE USING CAST(date || '-01' AS DATE);
ALTER TABLE stg_monthly_avg_fuel_prices_1 RENAME COLUMN "GEO" TO location;
ALTER TABLE stg_monthly_avg_fuel_prices_1 RENAME COLUMN "Type of fuel" TO fuel_type;
ALTER TABLE stg_monthly_avg_fuel_prices_1 RENAME COLUMN "VALUE" TO price;
ALTER TABLE stg_monthly_avg_fuel_prices_1 RENAME COLUMN price TO price_per_litre_cad;
UPDATE stg_monthly_avg_fuel_prices_1 
SET price_per_litre_cad = ROUND((price_per_litre_cad / 100)::NUMERIC, 2);

SELECT date, location, fuel_type, price_per_litre_cad
FROM stg_monthly_avg_fuel_prices_1
WHERE location ILIKE '%Alberta'
    AND fuel_type ILIKE '%diesel%self%'
ORDER BY date DESC;

-- Industrial Product Price Index Table
CREATE TABLE stg_industrial_product_price_index_01 AS
    SELECT "REF_DATE", "GEO", "North American Product Classification System (NAPCS)", "VALUE"
    FROM industrial_product_price_index;

ALTER TABLE stg_industrial_product_price_index_01 ALTER COLUMN "REF_DATE" TYPE DATE USING CAST("REF_DATE" || '-01' AS DATE);
ALTER TABLE stg_industrial_product_price_index_01 RENAME COLUMN "REF_DATE" TO date;
ALTER TABLE stg_industrial_product_price_index_01 RENAME COLUMN "GEO" TO location;
ALTER TABLE stg_industrial_product_price_index_01 RENAME COLUMN "North American Product Classification System (NAPCS)" TO na_product_classification;
ALTER TABLE stg_industrial_product_price_index_01 RENAME COLUMN "VALUE" TO price;
SELECT *
FROM stg_industrial_product_price_index_01
WHERE na_product_classification ILIKE '%Cement [46511]%';