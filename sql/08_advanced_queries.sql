
-- ============================================================
-- NovaShop | Day 06 - CRUD and Constraints
-- Database: MySQL 8.0.16+
-- Run once against the Day 04 schema, section by section.
-- Back up the database before applying structural changes.
-- Do not run alongside migrations 003, 004 and 005.
-- ============================================================

USE novashop;

-- ============================================================
-- NS-601 | 
-- ============================================================
USE novashop;

SELECT 
    p.id,
    p.nombre,
    c.nombre AS categoria,
    p.precio,
    ROUND((
        SELECT AVG(p2.precio)
        FROM productos AS p2
        WHERE p2.categoria_id = p.categoria_id
          AND p2.activo = 1
    ), 2) AS precio_promedio_categoria
FROM productos AS p
INNER JOIN categorias AS c
    ON p.categoria_id = c.id
WHERE p.activo = 1
  AND p.precio > (
      SELECT AVG(p3.precio)
      FROM productos AS p3
      WHERE p3.categoria_id = p.categoria_id
        AND p3.activo = 1
  )
ORDER BY c.nombre ASC, p.precio DESC;

-- ============================================================
-- NS-602 | 
-- ============================================================

USE novashop;

SELECT 
    c.id,
    c.nombre,
    LOWER(TRIM(c.email)) AS email
FROM clientes AS c
WHERE c.activo = 1 AND EXISTS ( 
	SELECT 1
    FROM pedidos AS p
    WHERE p.cliente_id = c.id
    AND p.estado = 'completado')
	AND NOT EXISTS (
		SELECT 1
		FROM pedidos AS p2
		WHERE p2.cliente_id = c.id
		AND p2.estado = 'cancelado')
    
ORDER BY nombre ASC;

-- ============================================================
-- NS-603 |
-- ============================================================
WITH resumen_inventario AS (
	SELECT 
		c.nombre AS categoria,
        COUNT(p.id) AS cantidad_productos,
        SUM(p.stock) AS unidades_disponibles,
        AVG(p.precio) AS precio_promedio,
        SUM(p.precio * p.stock) AS valor_inventario
	FROM productos AS p
    INNER JOIN categorias AS c
		ON p.categoria_id = c.id
	WHERE p.activo = 1
    GROUP BY c.id, c.nombre
)
SELECT categoria, 
    cantidad_productos,
    unidades_disponibles, 
    ROUND(precio_promedio, 2) AS precio_promedio,
	valor_inventario
FROM resumen_inventario
WHERE valor_inventario > 1000
ORDER BY valor_inventario DESC;

-- ============================================================
-- NS-604 | 
-- ============================================================

USE novashop;

CREATE OR REPLACE VIEW vw_gestion_catalogo AS
SELECT 
	p.id,
    p.nombre AS producto,
    c.nombre AS categoria,
    p.precio,
    p.stock,
	(p.precio * p.stock) AS valor_inventario,
    CASE 
		WHEN p.stock = 0 THEN 'Agotado'
		WHEN p.stock BETWEEN 1 AND 9 THEN 'Crítico'
		WHEN p.stock BETWEEN 10 AND 29 THEN 'Moderado'
		ELSE 'Óptimo'
	END AS estado_stock
FROM productos AS p
INNER JOIN categorias AS c
	ON p.categoria_id = c.id
WHERE p.activo = 1;
    
SELECT * 
FROM vw_gestion_catalogo
WHERE estado_stock IN ('Agotado', 'Crítico');

-- ============================================================
-- NS-605 | 
-- ============================================================

USE novashop;

SELECT 
    c.id,
    c.nombre,
    COUNT(p.id) AS total_pedidos,
    COUNT(CASE WHEN p.estado = 'completado' THEN 1 END) AS pedidos_completados,
    COALESCE(DATE_FORMAT(MAX(p.fecha), '%d/%m/%Y'), 'Sin pedidos') AS ultimo_pedido,
    DATEDIFF(CURDATE(), MAX(p.fecha)) AS dias_desde_ultimo_pedido,
    CASE 
        WHEN COUNT(p.id) = 0 THEN 'Sin actividad'
        WHEN COUNT(CASE WHEN p.estado = 'completado' THEN 1 END) >= 3 THEN 'Cliente frecuente'
        ELSE 'Cliente ocasional'
    END AS clasificacion_comercial
FROM clientes AS c
LEFT JOIN pedidos AS p
    ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY total_pedidos DESC, c.nombre ASC;



-- ============================================================
-- END OF DAY 06
-- ============================================================
