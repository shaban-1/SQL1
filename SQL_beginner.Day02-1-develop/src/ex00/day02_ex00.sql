select pizza.name, rating
from (select pizzeria.name, person_visits.person_id, pizzeria.rating from pizzeria
left join person_visits on person_visits.pizzeria_id = pizzeria.id) as pizza
where (person_id is null);