--COUNT
SELECT
  COUNT (*) AS total_order,
  COUNT (DISTINCT order_id) AS total_order2,
  SUM (num_of_item) AS total_item,
FROM bigquery-public-data.thelook_ecommerce.orders;

--Search data created in year 2025 only
SELECT
  COUNT (*) AS total_order,
  COUNT (DISTINCT order_id) AS total_order2,
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE created_at >= '2025-01-01' and created_at<= '2025-12-31';

--Search & count gender
SELECT
  gender,
  status,
  COUNT (DISTINCT order_id) AS total_order,
  SUM (num_of_item) AS total_item,
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY 1,2;

-- Both
SELECT
  gender,
  status,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2;

--Based formula: WHERE > GROUP BY > ORDER BY > LIMIT

--Want to show order more than 5000
SELECT
  status,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY 1
HAVING SUM(num_of_item)>5000;

--Want to show average of sold item in 2025 (AVERAGE)
SELECT
  status,
  user_id,
  gender,
  ROUND(AVG(num_of_item),3) AS avg_item_per_order,
  AVG(ROUND(num_of_item,2)) AS rata2_total_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2,3;

--Keluarin status, gender, total_item, rata-rata_item, nilai minimum item, dan nilai maksimum item dalam 1 query
SELECT
  status,
  gender,
  COUNT(DISTINCT order_id) AS total_order,
  SUM(num_of_item) AS total_item,
  AVG(num_of_item) as rata_rata,
  MIN(num_of_item) as min_item,
  MAX(num_of_item) as max_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY 1,2
HAVING total_item>1000
ORDER BY 1,2;

--Berapa jumlah order dengan status Shipped? (Tabel: orders)
SELECT
  status,
COUNT(DISTINCT order_id) AS total_order,
SUM(num_of_item) AS total_item,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE (status) = 'Shipped'
GROUP BY 1;

-- Untuk produk kategori Jeans, berapa rata-rata biaya (cost) dan rata-rata harga retailnya? Bulatkan 2 angka di belakang koma. (Tabel: products)

SELECT
  category,
ROUND(AVG(cost),2) AS avg_cost,
ROUND(AVG(retail_price),2) AS avg_retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE category='Jeans'
GROUP BY 1
