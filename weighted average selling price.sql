# MySQL query statement below
SELECT p.product_id, 
       ROUND(
            COALESCE(
                SUM(u.units * p.price) / NULLIF(SUM(u.units), 0)
            , 0)
       , 2) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
ON p.product_id = u.product_id
AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY product_id;

# LEFT JOIN to cover edge case if a product doesn't have any sold price
# COALESCE(NULL, 0) to ensure the result is zero for null/null case
# NULLIF(SUM(u.units) to ensure if in unitsold table, there is any actual entry with value 0 in the units column so that division by zero case is prevented