
-- ============================================================
-- NovaShop | Day 05 - CRUD and Constraints
-- Database: MySQL 8.0.16+
-- Run once against the Day 04 schema, section by section.
-- Back up the database before applying structural changes.
-- Do not run alongside migrations 003, 004 and 005.
-- ============================================================

USE novashop;

-- ============================================================
-- NS-501 | Product Management
-- ============================================================

-- 1. Insert multiple products in a single statement
INSERT INTO productos (id, nombre, categoria, precio, stock)
VALUES
    (9, 'Impresora', 'Computación', 180.00, 15),
    (10, 'Cable HDMI', 'Accesorios', 12.50, 40);

-- 2. Verify the inserted products and their identifiers
SELECT *
FROM productos
WHERE id IN (9, 10);

-- 3. Increase printer stock by five units
UPDATE productos
SET stock = stock + 5
WHERE id = 9;

-- 4. Apply a 10% discount to the HDMI cable
UPDATE productos
SET precio = precio * 0.90
WHERE id = 10;

-- 5. Verify updated product information
SELECT *
FROM productos
WHERE id IN (9, 10);

-- 6. Verify the target record before deletion
SELECT *
FROM productos
WHERE id = 10;

-- 7. Delete only the HDMI cable
DELETE FROM productos
WHERE id = 10;


-- ============================================================
-- NS-502 | Supplier Management
-- ============================================================

-- 1. Create the suppliers table with data constraints
CREATE TABLE proveedores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    calificacion DECIMAL(3, 2) NOT NULL,
    CONSTRAINT chk_calificacion
        CHECK (calificacion BETWEEN 0 AND 5),
    CONSTRAINT chk_proveedor_activo
        CHECK (activo IN (0, 1))
);

-- 2. Insert suppliers using automatically generated identifiers
INSERT INTO proveedores (nombre, email, calificacion)
VALUES
    ('Tech Solutions', 'ventas@example.com', 4.50),
    ('Nova Solutions', 'solutions@example.com', 3.50);

-- 3. Verify supplier records
SELECT *
FROM proveedores;

-- 4. Negative constraint tests
-- Execute individually when testing database constraints.

/*
-- Expected result: rejected due to duplicate email
INSERT INTO proveedores (nombre, email, calificacion)
VALUES ('Computrón', 'ventas@example.com', 3.50);
*/

/*
-- Expected result: rejected due to invalid rating
INSERT INTO proveedores (nombre, email, calificacion)
VALUES ('La Favorita', 'favorita@example.com', 6.50);
*/


-- ============================================================
-- NS-503 | Product Data Integrity
-- ============================================================

-- 1. Inspect the current product table structure
DESCRIBE productos;

-- 2. Identify invalid prices and stock values
-- Expected result: zero rows
-- Continue only if all existing records are valid.
SELECT *
FROM productos
WHERE precio IS NULL
   OR precio < 0
   OR stock IS NULL
   OR stock < 0;

-- 3. Strengthen product data integrity
ALTER TABLE productos
    MODIFY COLUMN precio DECIMAL(10, 2) NOT NULL,
    MODIFY COLUMN stock INT NOT NULL,

    ADD CONSTRAINT chk_productos_precio_no_negativo
        CHECK (precio >= 0),

    ADD CONSTRAINT chk_productos_stock_no_negativo
        CHECK (stock >= 0),

    ADD COLUMN activo BOOLEAN NOT NULL DEFAULT TRUE;

-- 4. Soft-delete Webcam without removing its record
UPDATE productos
SET activo = FALSE
WHERE id = 8;

-- 5. Retrieve active products only
SELECT *
FROM productos
WHERE activo = TRUE;


-- ============================================================
-- NS-504 | Category Normalization
-- ============================================================

-- 1. Create the categories table
CREATE TABLE categorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(150)
);

-- 2. Insert existing product categories
INSERT INTO categorias (nombre)
VALUES
    ('Computación'),
    ('Accesorios'),
    ('Audio');

-- 3. Add a nullable category identifier to products
ALTER TABLE productos
    ADD COLUMN categoria_id INT;

-- 4. Preview category migration
-- Verify that every product has a matching category.
SELECT
    p.id,
    p.nombre,
    p.categoria,
    c.id AS nueva_categoria_id
FROM productos AS p
LEFT JOIN categorias AS c
    ON p.categoria = c.nombre
WHERE p.categoria_id IS NULL;

-- 5. Preserve the original safe update configuration
SET @previous_safe_updates = @@SESSION.sql_safe_updates;

SET SESSION SQL_SAFE_UPDATES = 0;

-- 6. Migrate category identifiers using UPDATE JOIN
UPDATE productos AS p
INNER JOIN categorias AS c
    ON p.categoria = c.nombre
SET p.categoria_id = c.id
WHERE p.categoria_id IS NULL;

-- 7. Restore the original safe update configuration
-- Restore manually if the migration is interrupted.
SET SESSION SQL_SAFE_UPDATES = @previous_safe_updates;

-- 8. Verify that all products have an assigned category
-- Expected result: zero rows
-- Continue only if the validation succeeds.
SELECT *
FROM productos
WHERE categoria_id IS NULL;

-- 9. Enforce category referential integrity
ALTER TABLE productos
    MODIFY COLUMN categoria_id INT NOT NULL,

    ADD CONSTRAINT fk_productos_categorias
        FOREIGN KEY (categoria_id)
        REFERENCES categorias(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE;

-- 10. Retrieve products with their normalized categories
SELECT
    p.nombre AS producto,
    c.nombre AS categoria,
    p.precio,
    p.stock
FROM productos AS p
INNER JOIN categorias AS c
    ON p.categoria_id = c.id;

-- The original categoria column is temporarily preserved
-- to maintain compatibility with previous business reports.
-- Future migrations will remove this redundancy after
-- updating all dependent queries.


-- ============================================================
-- NS-505 | Customer Data Integrity and Lifecycle
-- ============================================================

-- 1. Identify duplicate customer emails
-- Expected result: zero rows
SELECT
    email,
    COUNT(*) AS total_registros
FROM clientes
GROUP BY email
HAVING COUNT(*) > 1;

-- 2. Identify customers with missing email addresses
-- Expected result: zero rows
SELECT
    id,
    nombre,
    email
FROM clientes
WHERE email IS NULL;

-- 3. Inspect existing customer constraints
SHOW CREATE TABLE clientes;

-- The Day 04 schema already defines email as NOT NULL
-- and UNIQUE. No additional modifications are required.
--
-- If the local schema differs, resolve invalid data first
-- and apply only the missing constraints.

-- Scenario A: NOT NULL is missing
/*
ALTER TABLE clientes
    MODIFY COLUMN email VARCHAR(150) NOT NULL;
*/

-- Scenario B: UNIQUE is missing
/*
ALTER TABLE clientes
    ADD CONSTRAINT uq_clientes_email UNIQUE (email);
*/

-- Scenario C: Both constraints are missing
/*
ALTER TABLE clientes
    MODIFY COLUMN email VARCHAR(150) NOT NULL,
    ADD CONSTRAINT uq_clientes_email UNIQUE (email);
*/

-- 4. Add customer account status
ALTER TABLE clientes
    ADD COLUMN activo BOOLEAN NOT NULL DEFAULT TRUE;

-- 5. Register a new customer
INSERT INTO clientes (id, nombre, email)
VALUES (
    6,
    'Carlos Mendoza',
    'carlos.mendoza@example.com'
);

-- 6. Verify the customer before deactivation
SELECT
    id,
    nombre,
    email
FROM clientes
WHERE id = 1;

-- 7. Soft-delete Ana Torres
UPDATE clientes
SET activo = FALSE
WHERE id = 1
  AND nombre = 'Ana Torres';

-- 8. Generate a customer activity and order history report
-- Include customers without associated orders.
SELECT
    c.id,
    c.nombre,
    c.email,
    c.activo,
    COUNT(p.id) AS total_pedidos
FROM clientes AS c
LEFT JOIN pedidos AS p
    ON c.id = p.cliente_id
GROUP BY
    c.id,
    c.nombre,
    c.email,
    c.activo
ORDER BY c.id;

-- 9. Referential integrity and soft deletion strategy

/*
Physical deletion of customers with associated orders
is not recommended because it may compromise historical
business information.

When a foreign key uses ON DELETE RESTRICT, the database
prevents deletion of customers with dependent orders.

ON DELETE CASCADE could remove associated order records
if other referential constraints permit the operation.

Properly enforced foreign keys prevent orphaned references.

Soft deletion preserves:

- Historical order information.
- Financial and accounting reports.
- Customer purchase history.
- Business auditing and traceability.
- Warranty and customer support information.

Inactive customers remain in the database while their
account status indicates that they are no longer active.
*/


-- ============================================================
-- END OF DAY 05
-- ============================================================
