select per1.name as person_name1,
	per2.name as person_name2,
    per1.address as common_address
from person as per1
cross join person as per2 where per1.name != per2.name and per1.address = per2.address and per1.id > per2.id
order by 1, 2, 3