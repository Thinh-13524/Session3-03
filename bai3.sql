Phân tích bài toán (Input / Output)
Input:
Bảng: CUSTOMERS
Các cột cần dùng để lọc: City, LastPurchaseDate, Email, Status
Output:
Chỉ cần:FullName, Email
Vì sao SELECT * là sai:
Bảng có hàng chục cột + hàng triệu record
SELECT * → lấy toàn bộ dữ liệu: Tốn RAM, tăng thời gian query, gây nghẽn hệ thống
Trong khi sếp chỉ cần 2 cột

Thiết kế logic lọc (WHERE)
Điều kiện nghiệp vụ:
Khách ở Hà Nội
City = 'Hà Nội'
Không mua hàng hơn 6 tháng (trước 01/04/2026)
LastPurchaseDate < '2025-10-01'
Có Email
Email IS NOT NULL
Tài khoản hoạt động
Status = 'Active'

SELECT FullName, Email
FROM CUSTOMERS
WHERE City = 'Ha Nội'
	AND LastPurchaseDate < '2025-10-01'
    AND Email IS NOT NULL
    AND Status = 'Active';