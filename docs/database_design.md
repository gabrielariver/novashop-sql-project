# NovaShop — Database Design

## Current relational model

```mermaid
erDiagram
    clientes ||--o{ pedidos : places
    pedidos ||--o{ detalle_pedido : contains
    productos ||--o{ detalle_pedido : includes
    clientes {
        int id PK
        varchar nombre
        varchar email UK
        varchar ciudad
    }
    pedidos {
        int id PK
        int cliente_id FK
        date fecha
        varchar estado
    }
    productos {
        int id PK
        varchar nombre
        varchar categoria
        decimal precio
        int stock
    }
    detalle_pedido {
        int id PK
        int pedido_id FK
        int producto_id FK
        int cantidad
        decimal precio_unitario
    }
```

## Design decisions

- A customer may place zero or many orders; each order references one customer.
- Orders and products have a many-to-many relationship through order details.
- Each detail references one order and one product.
- Historical unit prices are stored separately from current catalog prices.
- Customer emails are unique. Foreign keys enforce referential integrity.
- The current schema permits orders without details; enforcing business rules and positive quantities is future work.
- Sample orders do not automatically update stock.

## Sample data

8 products, 5 customers, 6 orders and 10 order details (29 rows).
