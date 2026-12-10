create database CauLenhIf;
use CauLenhIf;
create table orders(
id int primary key,
total_amount decimal (15,2) not null
);
delimiter //
create procedure sp_check_order_value (
in p_total_amount decimal(15,2)
)
begin
     if p_total_amount >=5000000 then
     select 'don hang gia tri cao' as 'thong bao';
     else
     select 'don hang binh thuong' as 'thong bao';
     end if ;
     end //
     delimiter ;
CALL sp_check_order_value(6000000);
CALL sp_check_order_value(2500000);
     