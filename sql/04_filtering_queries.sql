-- ==========================================
-- NovaShop - Product Filtering and Pagination
-- ==========================================

USE novashop;

-- NS-201: Advanced Product Filtering
SELECT nombre, categoria, precio, stock
FROM productos
WHERE categoria IN ('Audio', 'Accesorios')
    AND precio BETWEEN 20 AND 80
    AND stock >= 15
ORDER BY precio ASC;

-- NS-202: Inventory Alerts
SELECT nombre, categoria, precio, stock
FROM productos
WHERE NOT (categoria = "Audio")
	AND (stock < 15 OR precio > 500) 
ORDER BY stock ASC; 

-- NS-203: Product Search
SELECT nombre, categoria, precio, stock
FROM productos
WHERE (nombre LIKE 'M%' OR nombre LIKE '%ta%')
    AND precio IS NOT NULL
ORDER BY nombre ASC;

-- NS-204: Catalog Pagination
SELECT *
FROM productos
ORDER BY precio DESC, id ASC
LIMIT 3 OFFSET 3;

-- NS-205: Inventory Valuation
SELECT
    nombre,
    categoria,
    precio,
    stock,
    precio * stock AS total_inventario
FROM productos
WHERE categoria NOT IN ('Audio')
    AND precio NOT BETWEEN 10 AND 50
ORDER BY total_inventario DESC
LIMIT 3;
