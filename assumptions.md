# Assumptions and design decisions

1. The task is interpreted as a simulated order database, based on the SWYNEX task screen.
2. The minimum entities are Customer, Product, Order, and Order Item.
3. One customer may place many orders; one order contains one or more order items; one product may appear in many order items.
4. `order_items` resolves the many-to-many relationship between orders and products.
5. The purchased `unit_price` is copied into `order_items` to preserve the historical price.
6. Email is unique; quantities and prices cannot be negative; quantity must be greater than zero.
7. Order status is restricted to a defined list to avoid inconsistent values.
8. Sample records are illustrative because the official SWYNEX CSV/JSON inputs and validation file were not attached.
9. SQLite-compatible SQL is used for easy local demonstration. Confirm the required database engine in the official Learning Guide before final submission.

## Limitations
- No payment, shipment-address, refund, or inventory transaction tables are included because the visible task description does not require them.
- Stock is stored as a product attribute; this demo does not automatically decrement stock when an order is placed.
- Validation rules must be reconciled with the official Validation File before claiming task compliance.
