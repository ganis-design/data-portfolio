--query 1

select 
  *

from bigquery-public-data.thelook_ecommerce.users

limit 25;

--query 2

select 
  order_id, 
  status, 
  created_at

from bigquery-public-data.thelook_ecommerce.orders

limit 25;

--query 3

select 
  order_id, 
  status, 
  created_at

from bigquery-public-data.thelook_ecommerce.orders

order by created_at DESC

limit 25;

--query 4

select 
  order_id, 
  status, 
  created_at

from bigquery-public-data.thelook_ecommerce.orders

where status = 'Complete'

limit 25;

--query 5

select
  distinct status
from bigquery-public-data.thelook_ecommerce.orders
;

--query 6

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
--WHERE LOWER(status)='complete'
WHERE UPPER(status)='COMPLETE'
order by created_at DESC
LIMIT 10;

--query 7

SELECT
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
where status != 'complete'
;

SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete','Processing')
LIMIT 10;

SELECT
  order_id,
  status,
  created_at
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status = 'Complete' OR status='Processing'
LIMIT 10;

SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
where LOWER(status) = 'complete' AND num_of_item>2
LIMIT 10;

SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
where created_at BETWEEN '2025-01-01' and '2025-12-12' and status = 'Complete'
LIMIT 15;

SELECT
  order_id,
  status,
  created_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders
where created_at <='2025-12-12' and status = 'Complete'
LIMIT 15;
