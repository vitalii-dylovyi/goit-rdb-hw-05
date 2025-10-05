DELIMITER $$

DROP FUNCTION IF EXISTS divide_float $$
CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
RETURN a / b $$

DELIMITER ;

SELECT
	id,
	order_id,
	product_id,
	quantity,
	divide_float (quantity, 2.5) AS quantity_divided
FROM
	order_details;