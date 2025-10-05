SELECT
	*
FROM
	order_details od
WHERE
	EXISTS (
		SELECT
			1
		FROM
			orders o
		WHERE
			o.id = od.order_id
			AND o.shipper_id = 3
	);