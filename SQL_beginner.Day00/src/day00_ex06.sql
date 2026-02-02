select distinct 
	(select name from person where id = po.person_id) as person_name,
		case 
			when(select name from person where id = po.person_id) = 'Denis' then true
	     	else false 
		end as check_name
from person_order po
where po.menu_id in (13, 14, 18) 
  and po.order_date='2022.01.07'