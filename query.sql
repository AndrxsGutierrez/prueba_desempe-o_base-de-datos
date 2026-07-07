-- Inventario disponible por producto
SELECT name, unit_price, stock FROM products;

-- Historial de pedidos por ciudad
SELECT c2.name, SUM(d.quantity) AS volumen
FROM details_orders d
JOIN orders o on d.id_order = o.id
JOIN products p ON d.id_product = p.id
JOIN clients c on o.id_client = c.id
join city c2 on c.id_city = c2.id
GROUP BY c2.name
ORDER BY volumen DESC;

-- Total vendido por categoría
SELECT c.name AS category,
       SUM(p.unit_price * d.quantity) AS total_sale
FROM details_orders d
JOIN products p on p.id = d.id_product
JOIN category c on p.id_category = c.id
GROUP BY c.name
ORDER BY total_sale DESC;

-- Productos con menor inventario
SELECT name, unit_price, stock FROM products
ORDER BY stock ASC
LIMIT 5;

-- Clientes con mayor número de pedidos
SELECT c.name AS client,
       count(d.id_order)
FROM details_orders d
JOIN orders o on d.id_order = o.id
JOIN clients c on o.id_client = c.id
GROUP BY c.name
LIMIT 5;

-- Valor económico del inventario por centro de distribución
SELECT dc.name AS distribution_center,
       SUM(p.unit_price * p.stock) AS total
FROM details_orders d
JOIN orders o ON o.id = d.id_order
JOIN distribution_center dc on dc.id = o.id_distribution_center
JOIN products p on p.id = d.id_product
GROUP BY dc.name;