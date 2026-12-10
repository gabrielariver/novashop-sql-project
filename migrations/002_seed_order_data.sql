-- Sample data: execute once on empty order tables.
USE novashop;

INSERT INTO clientes (id, nombre, email, ciudad) VALUES
    (1, 'Ana Torres', 'ana@example.com', 'Quito'),
    (2, 'Carlos Ruiz', 'carlos@example.com', 'Guayaquil'),
    (3, 'Sofia Perez', 'sofia@example.com', 'Cuenca'),
    (4, 'Daniel Lopez', 'daniel@example.com', 'Quito'),
    (5, 'Valeria Mora', 'valeria@example.com', 'Ambato');

INSERT INTO pedidos (id, cliente_id, fecha, estado) VALUES
    (101, 1, '2026-12-01', 'completado'),
    (102, 2, '2026-12-02', 'completado'),
    (103, 1, '2026-12-03', 'pendiente'),
    (104, 3, '2026-12-04', 'completado'),
    (105, 4, '2026-12-05', 'cancelado'),
    (106, 2, '2026-12-06', 'pendiente');

INSERT INTO detalle_pedido (id, pedido_id, producto_id, cantidad, precio_unitario) VALUES
    (1, 101, 1, 1, 850.00),
    (2, 101, 2, 2, 15.00),
    (3, 102, 4, 1, 220.00),
    (4, 102, 3, 1, 35.00),
    (5, 103, 5, 2, 45.00),
    (6, 104, 7, 1, 320.00),
    (7, 104, 2, 1, 15.00),
    (8, 105, 6, 1, 80.00),
    (9, 106, 3, 2, 35.00),
    (10, 106, 5, 1, 45.00);
