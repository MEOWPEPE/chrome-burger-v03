select
date(order_date) as sales_day,
sum(total_price) as daily_revenue
from orders
group by sales_day
order by sales_day;

select 
   mi.name,
   sum(oi.quantity) as total_sold
from orderitems oi
join menuitems mi ON oi.item_id =  mi.item_id
group by mi.name
order by total_sold DESC;

select
  i.name,
  ri.quantity_needed,
  i.unit
from recipeitems
join menuitems mi ON ri.item_id = mi.item_id
join ingredients i ON ri.ingredient_id = i.ingredient_id
where mi.name = 'Bacon Cheeseburger';