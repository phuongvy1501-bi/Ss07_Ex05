/* * 1. Scalar Subquery là gì?
 * - Là một câu truy vấn lồng (Subquery) được đặt trong dấu ngoặc đơn, 
 * chỉ trả về duy nhất một giá trị (1 hàng và 1 cột). 
 * 2. Tại sao nó giải quyết được bài toán này?
 * - Phá vỡ giới hạn của GROUP BY: Thông thường khi dùng hàm AVG(), SQL sẽ gom 
 * toàn bộ dữ liệu lại thành 1 dòng, làm mất đi tính chi tiết. 
 * - Tính song hành: Đặt Scalar Subquery trong SELECT cho phép ta "treo" một 
 * hằng số động (Giá trung bình toàn sàn) ngay bên cạnh từng dòng dữ liệu chi tiết.
 * - Hiệu quả: SQL sẽ tính toán giá trị trung bình này và áp dụng vào phép trừ 
 * cho từng hàng (title, price) mà không làm mất đi định danh của từng khóa học.
 */

SELECT 
    title, 
    price,
    -- Tính toán cột ảo Price_Difference bằng cách lấy giá hiện tại trừ đi trung bình sàn
    (price - (SELECT AVG(price) FROM Courses)) AS Price_Difference
FROM 
    Courses;
