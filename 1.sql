SELECT order_id, customer_id, status, cancel_reason
FROM Orders
WHERE status = 'FAILED'
  AND cancel_reason IN (
        'KHACH_HUY',
        'QUAN_DONG_CUA',
        'KHONG_CO_TAI_XE',
        'BOM_HANG'
  );
  
  -- tiêu chí              or             in
  -- độ sạch code        dài            ngắn
  -- dễ mở rộng          rối             chỉ thêm vào list
  -- hiệu năng           kém hơn          tối ưu
  -- đọc hiểu            khó nhìn          rõ ràng
  
  -- nên dùng IN thay vì dùng OR vì dễ mở rộng, dễ đọc, hiệu năng tốt hơn
  -- luôn validate mảng đầu vào ở backend để tránh lỗi SQL khii rỗng