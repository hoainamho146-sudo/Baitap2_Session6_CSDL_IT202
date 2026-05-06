SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;

-- Phân tích lỗi
-- GROUP BY hotel_id nghĩa là: mỗi hotel_id sẽ gom thành 1 nhóm
-- MIN(price_per_night) → OK vì là hàm tổng hợp (lấy giá rẻ nhất của nhóm)
-- Nhưng room_name không nằm trong GROUP BY và cũng không phải aggregate

-- Vấn đề toán học:
-- Với mỗi hotel_id có nhiều room_name khác nhau,
-- thì khi đã gom nhóm lại thành 1 dòng:
-- Database phải chọn room_name nào để hiển thị?
-- → Không có câu trả lời xác định

-- MySQL Strict Mode (ONLY_FULL_GROUP_BY) sẽ chặn trường hợp này
-- để tránh trả về dữ liệu "ngẫu nhiên" hoặc sai logic

-- Sửa lại
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

-- Giải thích:
-- hotel_id: cột dùng để GROUP
-- MIN(price_per_night): giá rẻ nhất trong mỗi nhóm
-- Không còn cột "mơ hồ" → query hợp lệ