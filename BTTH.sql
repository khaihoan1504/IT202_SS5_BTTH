/*
1.dao động từ 2.000.000đ đến 5.000.000đ.

2. trạng thái đơn hàng không được ở trạng thái CANCELLED

3. Tùy biến hiển thị: Tạo một cột ảo tên là Alert_Level trên màn hình.
Nếu đơn hàng > 4.000.000đ, in ra 'Nguy hiểm', còn lại in ra 'Bình thường'.

4. Viết công thức tính toán OFF_SET
off_set = (current_page -1) * limit : n là muốn hiển thị trang nào
limit 5 offset 0
limit 5 offset 5
limit 5 offset 10

5. chặn lại
    if(page <= 0){
        page = 1;
    }
    if(limit <= 0){
        limit = 20;
    }
*/
select *
from orde_detail
where totl_amount between 2000000 and 5000000
and status <> 'CANCELLED'
and (
	note like '%GÂP%'
    or user_id is null
);

select *,
	case
		when total_amount > 400000000 then 'NGUY HIỂM'
        else 'BÌNH THƯỜNG'
	end as alert_level
from oder_detail

order by total_amount desc
limit 20 offset 40;
