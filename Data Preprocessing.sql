--- Cek Data Duplikat ---
SELECT
  transaction_id,
  date,
  branch_id,
  branch_name,
  branch_category,
  kota,
  provinsi,
  rating_cabang,
  customer_name,
  product_id,
  product_name,
  actual_price,
  discount_percentage,
  persentase_gross_laba,
  nett_sales,
  net_profit,
  rating_transaksi
FROM `kimia_farma.KF Analysis`
GROUP BY 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17
HAVING COUNT(*) > 1