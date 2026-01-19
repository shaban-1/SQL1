SET enable_seqscan = OFF;
EXPLAIN ANALYZE SELECT m.pizza_name, piz.name AS pizzeria_name
FROM menu AS m,pizzeria AS piz
WHERE m.pizzeria_id = piz.id;
