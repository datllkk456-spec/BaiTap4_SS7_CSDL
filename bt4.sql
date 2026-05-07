-- 1. Phân tích:
-- NOT IN hoạt động giống:

-- id != 1
-- AND id != 2
-- AND id != NULL

-- Vấn đề:
-- - So sánh với NULL luôn cho kết quả UNKNOWN.
-- - UNKNOWN trong biểu thức AND làm toàn bộ điều kiện
--   trở thành FALSE/UNKNOWN.

-- Ví dụ:
-- 5 NOT IN (1,2,NULL)

-- => (5 != 1)
-- AND (5 != 2)
-- AND (5 != NULL)

-- => TRUE
-- AND TRUE
-- AND UNKNOWN

-- => UNKNOWN

-- WHERE chỉ lấy các dòng TRUE,
-- nên toàn bộ truy vấn trả về rỗng.

-- 2. Cách vá lỗi:

-- Loại bỏ NULL ngay trong Subquery:

-- WHERE course_id IS NOT NULL

-- Hoặc dùng NOT EXISTS để an toàn hơn.

SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);