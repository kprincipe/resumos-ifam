show databases;
use bd_2026_lab;
show tables;

show procedure status;

select * from venda;
select * from itemvenda;
select * from produto;

-- set session transaction
-- isolation level serializable;

-- set session transaction
-- isolation level read uncommitted;

-- set session transaction
-- isolation level read committed;

-- delimiter $$
-- start transaction;
-- 	insert into venda(vencodigo, vendata, venfilcodigo, venclicodigo, venfuncodigo, venfpcodigo)
-- 	values(162, current_date(), 1, 1, 2, 1);

-- 	insert into itemvenda(itvvencodigo, itvprocodigo, itvqtde)
-- 	values(123, 4, 12);
--     
--     update produto
-- 	set prosaldo = prosaldo - 12
-- 	where procodigo = 4;
-- commit;
-- delimiter ;

-- delimiter $$
-- start transaction;
--     update produto
-- 	set prosaldo = prosaldo - 12
-- 	where procodigo = 2;
--     
--     select *
--     from produto
--     where procodigo = 2;
-- commit;
-- delimiter ;

start transaction;
	insert into venda(vencodigo, vendata, venfilcodigo, venclicodigo, venfuncodigo, venfpcodigo)
	values(3212, current_date(), 1, 1, 2, 1);

	insert into itemvenda(itvvencodigo, itvprocodigo, itvqtde)
	values(3212, 4, 12);
    
    update produto
	set prosaldo = prosaldo - 12
	where procodigo = 4;
commit;

show procedure status;