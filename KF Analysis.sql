--- TABEL ANALISIS ---
WITH KF_Analysis AS
(
SELECT 
  t.transaction_id,
  t.date AS order_date,
  t.branch_id,
  b.branch_name,
  b.branch_category,
  b.kota AS branch_city,
  b.provinsi AS branch_province,
  b.rating AS branch_ratings,
  i.Inventory_ID,
  i.product_name,
  i.opname_stock,
  p.product_category,
  t.customer_name,
  t.product_id,
  t.price AS actual_price,
  t.discount_percentage,
  (t.price - (t.price*t.discount_percentage)) AS discount_price,
  t.rating AS customer_ratings
FROM `kimia_farma.Transaction Table` AS t
LEFT JOIN `kimia_farma.Branch Office Table` AS b
ON t.branch_id = b.branch_id
LEFT JOIN `kimia_farma.Product Table` AS p
ON t.product_id = p.product_id
LEFT JOIN `kimia_farma.Inventory Table` AS i
ON b.branch_id = i.branch_id
)
SELECT * FROM KF_Analysis;