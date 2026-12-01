
-- NovaShop Database Project
-- Author: Gabriela Rivera
-- Module 01: SQL Fundamentals
-- Product catalog and inventory analysis

USE novashop;

-- 01. Retrieve the complete product catalog.

SELECT *
FROM productos;


-- 02. Retrieve basic commercial product information.

SELECT nombre, categoria, precio
FROM productos;


-- 03. Retrieve unique product categories.

SELECT DISTINCT categoria
FROM productos;


-- 04. Generate a commercial management report.

SELECT
    nombre AS producto,
    precio AS precio_unitario
FROM productos;


-- 05. Calculate the inventory value per product.

SELECT
    nombre,
    precio,
    stock,
    (precio * stock) AS valor_inventario
FROM productos;


-- 06. Calculate product prices after a 15% discount.

SELECT
    nombre,
    precio AS precio_original,
    precio - (precio * 0.15) AS precio_final
FROM productos;


-- 07. Project inventory after receiving 10 additional units.

SELECT
    nombre,
    stock,
    stock + 10 AS stock_proyectado
FROM productos;


-- 08. Retrieve unique category and price combinations.

SELECT DISTINCT
    categoria,
    precio
FROM productos;


-- 09. Retrieve product information using a table alias.

SELECT
    p.nombre,
    p.precio,
    p.stock
FROM productos AS p;


-- 10. Generate a comprehensive commercial report.

SELECT
    nombre AS producto,
    categoria,
    precio,
    stock AS unidades,
    (precio * stock) AS valor_inventario
FROM productos;
