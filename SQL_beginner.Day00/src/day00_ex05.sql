select distinct 
	(select name from person where id= po.person_id) as name
from person_order po
where po.menu_id in (13, 14, 18) 
  and po.order_date='2022.01.07'