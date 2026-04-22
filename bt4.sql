-- việc truy vấn bên ngoài sụp đổ vì where chỉ lọc giá trị true nếu null toàn bộ truy vấn bên ngoài sẽ ko trả về bất kỳ dòng nào 
-- để sửa lại phải sử dụng thêm where 
select *  
from Courses
where id not in (
    select course_id 
    from Enrollments 
    where course_id is NOT NULL
);
