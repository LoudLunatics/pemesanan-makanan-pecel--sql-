-- Detail pesanan lengkap
SELECT
  o.id AS order_id,
  c.name AS customer,
  m.name AS menu,
  oi.qty,
  oi.price,
  (oi.qty * oi.price) AS subtotal
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN menu m ON oi.menu_id = m.id;

-- Hitung total per pesanan
SELECT
  order_id,
  SUM(qty * price) AS total
FROM order_items
GROUP BY order_id;

-- Update total ke tabel orders
UPDATE orders o
SET total = (
  SELECT SUM(qty * price)
  FROM order_items
  WHERE order_id = o.id
);

-- Total penjualan hari ini
SELECT SUM(total)
FROM orders
WHERE DATE(order_date) = CURRENT_DATE;

-- Menu paling laris
SELECT
  m.name,
  SUM(oi.qty) AS total_terjual
FROM order_items oi
JOIN menu m ON oi.menu_id = m.id
GROUP BY m.name
ORDER BY total_terjual DESC;
