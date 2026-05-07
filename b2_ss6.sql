CREATE DATABASE ss06_b2;
USE ss06_b2;

-- Luật của SQL: Mọi bảng nằm sau mệnh đề FROM đều bắt buộc phải có tên để hệ thống có thể gọi và lấy dữ liệu.
-- Nguyên nhân lỗi: Subquery của bạn tạo ra một bảng ảo nhưng nó lại vô danh không có tên.
-- Giải pháp: Bạn chỉ cần gán cho bảng ảo đó một cái tên là hệ thống sẽ hiểu và chạy bình thường.

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);

-- cách sửa
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Students;