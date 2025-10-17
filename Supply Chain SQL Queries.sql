use supply_chain_project;


-- (1) Busiest shipping routes by order volume.
-- A shipping route is defined as the combination of an origin port and a destination port.
-- This query counts the number of order for each unique order route.

SELECT origin_port, destination_port, COUNT(order_id) AS number_of_orders
FROM order_list
GROUP BY origin_port, destination_port
ORDER BY number_of_orders DESC;



-- (2) Total operational cost for each warehouse.
-- This query calculates the total cost by multiplying the quantity of units shipped from each plant by the cost per unit for that plant.

SELECT ol.plant_code, CAST(SUM(ol.unit_quantity * wc.cost_per_unit) AS SIGNED) AS total_warehouse_cost
FROM order_list AS ol
JOIN wh_rates AS wc ON ol.plant_code = wc.wh
GROUP BY ol.plant_code
ORDER BY total_warehouse_cost DESC;



-- (3) Which carriers are the fastest and most reliable.
-- This query analyzes the performance of each shipping carrier. Avg days late, Avg transportation time, and the total # of orders handled

SELECT carrier, ROUND(AVG(ship_day_late_count), 2) AS avg_late_days, ROUND(AVG(tpt), 2) AS avg_transportation_time, COUNT(order_id) AS total_orders
FROM order_list
GROUP BY carrier
ORDER BY avg_late_days DESC;



-- (4) Top 10 best selling products. This query shows total orders, total units, and total weight shipped. Ordered by total units.

SELECT product_id, COUNT(order_id) AS total_orders, SUM(unit_quantity) AS total_units_shipped, CAST(SUM(weight) AS SIGNED) AS total_weight_shipped
FROM order_list
GROUP BY product_id
ORDER BY total_units_shipped DESC
LIMIT 10;



-- (5) Comparing service levels. This query shows the avg transport days, avg days late, and total number of orders for each type of service level.
-- It is ordered by total number of orders.

SELECT service_level, ROUND(AVG(tpt), 2) AS avg_transport_days, ROUND(AVG(ship_day_late_count), 2) AS avg_late_days, COUNT(order_id) AS number_of_orders
FROM order_list
GROUP BY service_level
ORDER BY number_of_orders DESC;
















