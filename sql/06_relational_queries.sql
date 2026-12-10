-- ==========================================
-- NovaShop - Inventory Analytics
-- ==========================================

USE novashop;

-- NS-401: Customer Order History
SELECT 
	c.nombre AS cliente,
    c.ciudad, 
    p.id AS identificador_pedido,
    p.fecha,
    p.estado
FROM clientes AS c
INNER JOIN pedidos AS p
	ON c.id = p.cliente_id
WHERE p.estado != 'cancelado'
ORDER BY p.fecha DESC;

-- NS-402: Customer Engagement Report
SELECT 
    c.id,
    c.nombre AS cliente,
    COUNT(p.id) AS total_pedidos,
    COUNT(CASE WHEN p.estado = 'completado' THEN 1 END) AS pedidos_completados
FROM clientes AS c
LEFT JOIN pedidos AS p 
    ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY total_pedidos DESC, c.id ASC;

-- NS-403: Order Details and Billing

SELECT 
    p.id AS identificador,
    c.nombre AS cliente,
    pr.nombre AS producto,
    d.cantidad,
    d.precio_unitario,
    d.cantidad * d.precio_unitario AS subtotal
FROM clientes AS c
INNER JOIN pedidos AS p
    ON c.id = p.cliente_id
INNER JOIN detalle_pedido AS d
    ON p.id = d.pedido_id
INNER JOIN productos AS pr
    ON d.producto_id = pr.id
WHERE p.estado = 'completado'
ORDER BY p.id ASC, subtotal DESC ;
    
-- NS-404: Completed Sales by Category
USE novashop;

SELECT 
    pr.categoria,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.cantidad * d.precio_unitario) AS importe_total
FROM productos AS pr
INNER JOIN detalle_pedido AS d
    ON pr.id = d.producto_id
INNER JOIN pedidos AS p
    ON d.pedido_id = p.id
WHERE p.estado = 'completado'
GROUP BY pr.categoria
HAVING SUM(d.cantidad * d.precio_unitario) > 100
ORDER BY importe_total DESC;


-- NS-405: Business Opportunity Report
SELECT 
    'Cliente sin pedidos' AS tipo_oportunidad,
    c.nombre AS nombre
FROM clientes AS c
LEFT JOIN pedidos AS p 
    ON c.id = p.cliente_id
WHERE p.id IS NULL

UNION ALL

SELECT 
    'Producto sin pedidos' AS tipo_oportunidad,
    pr.nombre AS nombre
FROM productos AS pr
LEFT JOIN detalle_pedido AS d 
    ON pr.id = d.producto_id
WHERE d.pedido_id IS NULL;
