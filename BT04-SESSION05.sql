CREATE DATABASE bai4;
USE bai4;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    status ENUM ('AVAILABLE','UNAVAILABLE'),
    reason_code ENUM ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG'),
    created_at DATE
);

INSERT INTO orders (customer_id, status, reason_code, created_at) VALUES
(101, 'AVAILABLE', NULL, '2026-04-15'),
(102, 'UNAVAILABLE', 'KHACH_HUY', '2026-04-15'),
(103, 'AVAILABLE', NULL, '2026-04-16'),
(104, 'UNAVAILABLE', 'QUAN_DONG_CUA', '2026-04-16'),
(105, 'UNAVAILABLE', 'KHONG_CO_TAI_XE', '2026-04-17'),
(106, 'UNAVAILABLE', 'BOM_HANG', '2026-04-17'),
(107, 'AVAILABLE', NULL, '2026-04-18'),
(108, 'UNAVAILABLE', 'KHACH_HUY', '2026-04-18');

SELECT *
FROM orders
WHERE reason_code = 'KHACH_HUY'
   OR reason_code = 'QUAN_DONG_CUA'
   OR reason_code = 'KHONG_CO_TAI_XE'
   OR reason_code = 'BOM_HANG'
ORDER BY created_at DESC;