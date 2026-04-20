/*
1. Lọc đơn hàng theo giá trị từ 2 triệu đến 5 triệu
=> đảm bảo chỉ lấy các đơn trong khoảng yêu cầu
total_amount BETWEEN 2000000 AND 5000000

2. Loại bỏ các đơn đã bị hủy
=> status phải khác 'CANCELLED'
status != 'CANCELLED'

3. Bẫy quan trọng với OR:
Nếu không dùng ngoặc, SQL sẽ hiểu sai:
A AND B AND C OR D = (A AND B AND C) OR D
=> chỉ cần D đúng (user_id IS NULL) là bỏ qua hết điều kiện trước
=> gây lọt đơn sai (đơn CANCELLED, đơn > 5 triệu)

=> Cách đúng: dùng ngoặc để khóa điều kiện OR
AND (note LIKE '%gấp%' OR user_id IS NULL)

*/


SELECT 
    order_id,
    total_amount,
    status,
    note,
    user_id,
    CASE
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000
  AND status != 'CANCELLED'
  AND (
        note LIKE '%gấp%'
        OR user_id IS NULL
      )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;