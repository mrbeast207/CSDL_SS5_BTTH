create database a;
use a;
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT unique,
    total_amount DECIMAL(15,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    note VARCHAR(255)
);
INSERT INTO orders (order_id, user_id, total_amount, status, note) VALUES
(1, 101, 2500000, 'PAID', 'giao gấp cho khách VIP'),
(2, NULL, 3000000, 'PAID', 'đơn hệ thống'),
(3, 102, 4500000, 'SHIPPED', 'xử lý gấp'),
(4, NULL, 4800000, 'PAID', 'auto generate'),
(5, 103, 2100000, 'PROCESSING', 'gấp nhẹ'),
(6, NULL, 3900000, 'PAID', 'đơn test hệ thống'),
(7, 104, 3000000, 'CANCELLED', 'gấp nhưng đã hủy'),
(8, NULL, 4000000, 'CANCELLED', 'auto nhưng hủy'),
(9, 105, 1000000, 'PAID', 'gấp nhưng quá nhỏ'),
(10, NULL, 6000000, 'PAID', 'auto nhưng quá lớn'),
(11, 106, 3000000, 'PAID', 'bình thường'),
(12, 107, 3500000, 'SHIPPED', 'không có gì đặc biệt'),
(13, NULL, 7000000, 'PAID', 'auto lớn bất thường'),
(14, 108, 3000000, 'CANCELLED', 'gấp cực'),
(15, 109, 2200000, 'PAID', 'gấp xử lý ngay'),
(16, NULL, 4100000, 'PROCESSING', 'auto urgent'),
(17, 110, 5000000, 'PAID', 'gấp cuối ngày'),
(18, NULL, 2000000, 'SHIPPED', 'đơn hệ thống'),
(19, 111, 4300000, 'PAID', 'gấp nhanh'),
(20, NULL, 2600000, 'PROCESSING', 'auto order');
select * ,
case 
when total_amount > 4000000 then 'nguy hiem'
else 'binh thuong' 
end as Alert_Level 
from orders
where total_amount between  2000000 and 5000000 and 
status <> 'CANCELLED' and
note like '%gấp%' or user_id is null
order by total_amount desc 
limit 3 offset 9 ;
