
-- NovaShop Database Project
-- Sample product data
-- Execute once on a newly initialized database.

USE novashop;

INSERT INTO productos
    (id, nombre, categoria, precio, stock)
VALUES
    (1, 'Laptop', 'Computación', 850, 12),
    (2, 'Mouse', 'Accesorios', 15, 50),
    (3, 'Teclado', 'Accesorios', 35, 30),
    (4, 'Monitor', 'Computación', 220, 18),
    (5, 'Audífonos', 'Audio', 45, 25),
    (6, 'Micrófono', 'Audio', 80, 10),
    (7, 'Tablet', 'Computación', 320, 8),
    (8, 'Webcam', 'Accesorios', 60, 20);
