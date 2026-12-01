
# Database Design

## Entity Relationship Diagram

The following diagram represents the planned relational
database structure for NovaShop.

```mermaid
erDiagram
    clientes ||--o{ pedidos : places
    pedidos ||--|{ detalle_pedido : contains
    productos ||--o{ detalle_pedido : includes

    clientes {
        INT id PK
        VARCHAR nombre
        VARCHAR email
        VARCHAR ciudad
    }

    pedidos {
        INT id PK
        INT cliente_id FK
        DATE fecha
        VARCHAR estado
    }

    productos {
        INT id PK
        VARCHAR nombre
        VARCHAR categoria
        DECIMAL precio
        INT stock
    }

    detalle_pedido {
        INT id PK
        INT pedido_id FK
        INT producto_id FK
        INT cantidad
        DECIMAL precio_unitario
    }
```

## Relationships

- One customer can place multiple orders.
- One order can contain multiple order details.
- One product can appear in multiple order details.
- The order details table connects orders and products.

## Implementation Status

| Entity | Status |
|---|---|
| productos | Implemented |
| clientes | Planned |
| pedidos | Planned |
| detalle_pedido | Planned |

The remaining entities will be implemented in future
development stages.
