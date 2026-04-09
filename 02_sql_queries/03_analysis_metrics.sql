CREATE OR REPLACE VIEW construction_metrics_master AS(
    SELECT 
        f.date, f.location, f.price_per_litre_cad as diesel_price, c.price as price_index
    FROM stg_monthly_avg_fuel_prices_1 as f
    JOIN stg_industrial_product_price_index_01 as c
    ON f."date" = c."date"
    WHERE 
        f.fuel_type ILIKE '%diesel%self%' 
        AND f.location ILIKE '%Alberta%'
        AND c.na_product_classification ILIKE '%Cement [46511]%'
    ORDER BY f.date
);