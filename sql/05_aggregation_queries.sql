-- ==========================================
-- NovaShop - Inventory Analytics
-- ==========================================

USE novashop;

-- NS-301: Inventory KPI Summary
SELECT 
    COUNT(*) AS total_producto,
    COUNT(DISTINCT categoria) AS total_categorias,
    SUM(stock) AS unidades_disponibles,
    SUM(precio * stock) AS valor_economico,
    ROUND(AVG(precio), 2) AS precio_promedio,
    MIN(precio) AS precio_minimo,
    MAX(precio) AS precio_maximo
FROM productos;

-- NS-302: Category Performance Report
SELECT
    categoria,
    COUNT(*) AS total_productos,
    SUM(stock) AS total_unidades,
    ROUND(AVG(precio),2) AS precio_promedio,
    SUM(precio * stock) AS valor_economico
FROM productos
GROUP BY categoria
ORDER BY valor_economico DESC;

-- NS-303: High-Value Inventory Categories
SELECT
    categoria,
    COUNT(*) AS total_productos,
    SUM(stock) AS total_unidades,
    SUM(precio * stock) AS valor_economico
FROM productos
WHERE precio > 30 AND stock > 0
GROUP BY categoria
HAVING COUNT(*) >= 2
    AND SUM(precio * stock) > 1000
ORDER BY valor_economico DESC;

-- NS-304: Category Pricing Analysis
SELECT
    categoria, precio,
    COUNT(*) AS productos_compartidos,
    SUM(stock) AS unidades_disponibles
FROM productos
GROUP BY categoria, precio
ORDER BY categoria ASC, precio DESC;

-- NS-305: Stock Planning and Data Quality
SELECT
    categoria,
    COUNT(*) AS total_productos,
    COUNT(precio) AS precio_registrado, 
    ROUND(AVG(stock),2) AS promedio_stock,
    CEIL(AVG(stock)) AS promedio_superior,
    FLOOR(AVG(stock)) AS promedio_inferior,
    SUM(precio*stock) AS valor_inventario
    
FROM productos
GROUP BY categoria
HAVING SUM(stock)> 30;