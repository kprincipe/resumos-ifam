use bd2026;

/*
*	Trigger monitora eventos em uma tabela
*	--> DML (Data manipulation Language)
*
*	Referenciar:
	*	INSERT: new
	*	UPDATE: new, old
	*	DELETE: old
*	
*	Eventos ocorrem ANTES ou DEPOIS na tabela: before insert on TABELA, after insert on TABELA
*
*	Só é possível ter UM ÚNICO trigger por evento de tabela!!!
*/

delimiter $$
create trigger tg_soma after insert on cliente
for each row
begin
	update bairro
    set baiqtdepessoas =  baiqtdepessoas + 1
    where baicodigo = new.clibaicodigo;
end$$
delimiter ;

delimiter $$
create trigger tg_subt after insert on cliente
for each row
begin
	update bairro
    set baiqtdepessoas =  baiqtdepessoas + 1
    where baicodigo = new.clibaicodigo;
end$$
delimiter ;

CREATE TABLE `bairro_log` (
	`baicodigo` int(11) NOT NULL DEFAULT 0,
	`bainome` varchar(30) NOT NULL,
	`baizoncodigo` int(11) NOT NULL,
	`baiqtdepessoas` int(10) unsigned NOT NULL DEFAULT 0,
    `data_hora` datetime,
    `usuario` varchar(30),
    `maquina` varchar(30)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

drop table bairro_log;

delimiter $$
create trigger tg_bairro_log after delete on bairro
for each row
begin
	declare v_usuario varchar(30) default substring(user(), 1, locate('@', user()) - 1);
    declare v_maquina varchar(30) default substring(user(), locate('@', user()) + 1);
    
	insert into bairro_log
    values (old.baicodigo,
			old.bainome,
			old.baizoncodigo,
            old.baiqtdepessoas,
            current_date(),
            v_usuario,
            v_maquina);
end$$
delimiter ;

drop trigger tg_bairro_log;

select *
from bairro;

select * from bairro_log;

delete from bairro
where baicodigo = null;

-- maquina
select substring(user(), locate('@', user()) + 1);

-- usuario
select substring(user(), 1, locate('@', user()) - 1);

insert into bairro (baicodigo, bainome, baizoncodigo, baiqtdepessoas)
values (20, 'COLONIA SANTO ANTONIO', 2, 123);

select * from bairro;

delimiter $$
create trigger tg_ajusta_saldo before insert on itemvenda
for each row
begin
	declare v_saldo int default 0;
    set v_saldo = (select prosaldo from produto where procodigo = new.itvprocodigo);
    
    if v_saldo < new.itvqtde then
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Operação inválida. Saldo insuficiente.';
    else
		update produto
		set prosaldo = prosaldo - new.itvqtde
		where procodigo = new.itvprocodigo;
	end if;
end$$
delimiter ;

select * from itemvenda;

insert into itemvenda values
	(1, 3, 10);
    
show variables like 'event%';
set global event_scheduler=on;

select * from produto;


create event ev_incrementa_saldo
on schedule
every 1 minute
do
	update produto
    set prosaldo = prosaldo + 1
    where procodigo = 3;

show events;

alter event ev_incrementa_saldo
disable;

-- METADADOS

use information_schema;

show tables;

/*
	|-----------| 1..n   	   |--------| 1..n		 |---------|
	| Databases | -------------| Tables |------------| Columns |
    |-----------|			   |--------|			 |---------|
									|
                                    |
						  |-------------------|
						  | Table Constraints |
						  |-------------------|
*/

select * from schemata;

select * from tables
where table_schema = 'bd2026';

select * from columns
where table_schema = 'bd2026';
