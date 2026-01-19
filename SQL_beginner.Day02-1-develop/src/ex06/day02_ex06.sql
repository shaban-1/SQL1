select menu.pizza_name, pizzeria.name as pizzeria_name
from person_order
inner join menu on person_order.menu_id = menu.id
inner join pizzeria on menu.pizzeria_id= pizzeria.id
inner join person on person_order.person_id = person.id
where person.name = 'Denis' or person.name = 'Anna'
order by pizza_name, pizzeria_name;