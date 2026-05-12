-- xóa thủ tục cũ nếu đã tồn tại để tránh lỗi ghi đè
drop procedure if exists addinventory;

-- đổi delimiter để định nghĩa khối lệnh cho procedure
delimiter //

create procedure addinventory(in p_item_id int, in p_quantity int)
begin
    -- kiểm tra điều kiện: số lượng nhập vào phải lớn hơn 0 theo quy tắc hệ thống
    if p_quantity > 0 then
        -- nếu hợp lệ, tiến hành cộng dồn vào kho hiện tại
        update inventory 
        set stock_quantity = stock_quantity + p_quantity 
        where item_id = p_item_id;
        
        -- thông báo kết quả thành công
        select 'nhập kho thành công.' as message;
    else
        -- nếu số lượng <= 0, chặn hành động và thông báo lỗi cho người dùng
        -- việc này giúp ngăn chặn các lỗi nhập liệu vô ý (số âm) gây mất hàng
        select 'lỗi: số lượng nhập kho bắt buộc phải lớn hơn 0.' as message;
    end if;
end //

-- trả lại delimiter mặc định
delimiter ;

-- lệnh gọi thử nghiệm để kiểm tra lỗi nhập số âm (kết quả: sẽ báo lỗi, kho không bị trừ)
call addinventory(10, -500);

-- lệnh gọi thử nghiệm nhập số dương hợp lệ (kết quả: kho sẽ tăng thêm 100)
call addinventory(10, 100);