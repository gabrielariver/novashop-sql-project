-- ==========================================
-- NovaShop - Inventory Analytics
-- ==========================================

USE novashop;

-- NS-401: Pedidos y clientes de Quito
SELECT 
	c.nombre, 
    c.ciudad,
    p.id AS id_pedido, 
    p.estado
FROM clientes AS c
INNER JOIN pedidos AS p
	ON p.cliente_id = c.id
WHERE c.ciudad = 'Quito';

-- NS-402: Catálogo y actividad comercial
SELECT
    pr.id AS identificador,
    pr.nombre,
    COUNT(DISTINCT d.pedido_id) AS total_pedidos
FROM productos AS pr
LEFT JOIN detalle_pedido AS d
    ON pr.id = d.producto_id
GROUP BY pr.id, pr.nombre;
	
-- NS-403: Historial de compras por cliente
SELECT 
	c.nombre,
    p.id AS identificador_pedido,
    pr.nombre AS nombre_producto,
    d.cantidad,
    d.precio_unitario * d.cantidad AS subtotal
FROM clientes AS c
INNER JOIN pedidos AS p
	ON c.id = p.cliente_id
INNER JOIN detalle_pedido AS d
	ON p.id = d.pedido_id
INNER JOIN productos AS pr 
	ON d.producto_id = pr.id
WHERE p.estado = 'pendiente'
ORDER BY subtotal DESC;
    
    
