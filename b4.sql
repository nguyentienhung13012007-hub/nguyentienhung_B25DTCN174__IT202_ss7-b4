-- Biểu thức x NOT IN (1, 2, NULL) tương đương với:
-- NOT (x = 1 OR x = 2 OR x = NULL)
-- Theo quy tắc so sánh với NULL, bất kỳ phép so sánh nào với NULL (như x = NULL) đều trả về UNKNOWN.
-- Do đó, biểu thức trở thành: NOT (x = 1 OR x = 2 OR UNKNOWN).

-- Để bảo vệ câu lệnh khỏi dữ liệu rác, bạn cần loại bỏ các giá trị NULL ngay trong Subquery để đảm bảo danh sách so sánh chỉ chứa các giá trị hợp lệ.
-- Mệnh đề cần thêm: WHERE course_id IS NOT NULL
-- sửa :

SELECT * FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);
