show databases;
use bd_cidades;
show tables;

use bd2026;
select *
from formapagamento;

use trab01;

show tables from
information_schema;

select *
from information_schema.REFERENTIAL_CONSTRAINTS;

desc information_schema.COLUMNS;

show databases;

call listar_atributos('bd2026', 'estado');

delimiter $$
create procedure listar_atributos(banco varchar(64), tabela varchar(64))
begin
	select COLUMN_NAME
	from information_schema.COLUMNS
	where TABLE_SCHEMA = banco
	and TABLE_NAME = tabela;
end$$
delimiter ;

drop procedure listar_atributos;

call listar_atributos('bd2026', 'venda');

-- Inserir venda
delimiter $$
create procedure sp_inserir_venda(p_filcodigo int(11), p_clicodigo int(11), p_funcodigo int(11), p_fpcodigo smallint(5))
begin
	declare filcodigo_existe boolean default p_filcodigo in (select filcodigo from bd2026.filial);
	declare clicodigo_existe boolean default p_clicodigo in (select clicodigo from bd2026.cliente);
    declare funcodigo_existe boolean default p_funcodigo in (select funcodigo from bd2026.funcionario);
    declare fpcodigo_existe boolean default p_fpcodigo in (select fpcodigo from bd2026.formapagamento);
    
    select clicodigo_existe;
    
    if clicodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Filial inexistente';
    end if;
    
	if clicodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cliente inexistente';
    end if;
    
    if funcodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Funcionario inexistente';
    end if;
    
    if fpcodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Forma de pagamento inexistente';
    end if;
    
	insert into bd2026.venda(vencodigo, vendata, venfilcodigo, venclicodigo, venfuncodigo, venfpcodigo)
    values(null, current_date(), p_filcodigo, p_clicodigo, p_funcodigo, p_fpcodigo);
end$$
delimiter ;
drop procedure sp_inserir_venda;