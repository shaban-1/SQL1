SET enable_seqscan = OFF;
CREATE UNIQUE INDEX IF NOT EXISTS idx_menu_unique ON menu(pizzeria_id, pizza_name);

EXPLAIN ANALYZE SELECT pizzeria_id, pizza_name, price
FROM menu
WHERE pizza_name = 'supreme pizza' AND pizzeria_id = 1;
