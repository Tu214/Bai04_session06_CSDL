create database session06_sql;
use session06_sql;

/*
	1. Gánh nặng lên RAM (Bộ nhớ tạm)
	- Cách 1 (Lọc trễ bằng HAVING): Database buộc phải nạp toàn bộ hàng triệu đơn hàng (bao gồm cả đơn Hủy, Lỗi, Nháp) vào RAM để bắt đầu phân loại.
	Nếu bảng có 10 triệu dòng, nó phải giữ 10 triệu dòng đó trong bộ nhớ.
	Điều này dễ dẫn đến tình trạng Tràn bộ nhớ, 
	khiến Database phải ghi dữ liệu tạm xuống ổ cứng, làm tốc độ chậm đi hàng trăm lần.
	- Cách 2 (Lọc sớm bằng WHERE): Database chỉ nạp những dòng có status = 'COMPLETED'. Nếu tỷ lệ đơn thành công chỉ chiếm 30%, 
	thì RAM chỉ cần gánh 3 triệu dòng thay vì 10 triệu. Bộ nhớ được giải phóng sớm, giúp hệ thống chạy mượt mà.

	2. Gánh nặng lên CPU (Bộ vi xử lý)
	- Cách 1: CPU phải lãng phí công suất để thực hiện các hàm tổng hợp như COUNT và AVG trên cả những đơn hàng thất bại.
	bắt CPU tính toán doanh thu trung bình cho những đơn hàng 0 đồng hoặc đơn bị hủy.
	- Cách 2: CPU chỉ tập trung tính toán trên tập dữ liệu "sạch".Giúp giảm tải CPU xuống mức tối thiểu.
*/

-- Thực thi

SELECT 
    hotel_id, 
    COUNT(*) AS total_completed,  
    AVG(total_price) AS average_price 
FROM 
    hothel
WHERE 
    status = 'COMPLETED' 
GROUP BY 
    hotel_id
HAVING 
    COUNT(*) >= 50 
    AND 
    AVG(total_price) > 3000000;