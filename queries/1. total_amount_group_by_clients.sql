SELECT clients.name AS client_name, SUM(order_items.quantity * order_items.price) AS total_amount
FROM clients
JOIN orders ON orders.client_id = clients.client_id
JOIN order_items ON order_items.order_id = orders.order_id
GROUP BY clients.client_id, clients.name
ORDER BY total_amount DESC;
