INSERT INTO customers (name) VALUES
('Budi'),
('Siti'),
('Andi');

INSERT INTO menu (name, price) VALUES
('Pecel Lele', 15000),
('Ayam Goreng', 18000),
('Tahu Tempe', 7000),
('Es Teh', 5000);

INSERT INTO orders (customer_id, total)
VALUES
(1, 0),
(2, 0);

INSERT INTO order_items (order_id, menu_id, qty, price)
VALUES
(1, 1, 1, 15000),
(1, 4, 2, 5000),
(2, 2, 1, 18000),
(2, 3, 1, 7000);
