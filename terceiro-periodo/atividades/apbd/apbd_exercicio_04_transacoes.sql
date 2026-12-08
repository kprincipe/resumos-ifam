use bd_2026_lab;
use trab01;
show databases;


create table funcionariocomissao(
	fcfuncodigo int not null,
    fcanomes varchar(6) not null,
    fcvalor decimal(6,2) not null,
    key `fcfuncodigo` (`fcfuncodigo`),
    constraint fk_funcodigo
    foreign key (`fcfuncodigo`) references `funcionario`(`funcodigo`)
);

-- Inserir venda
delimiter $$
create procedure sp_inserir_venda(p_filcodigo int, p_clicodigo int, p_funcodigo int, p_fpcodigo smallint(5))
begin
	declare filcodigo_existe boolean default p_filcodigo in (select filcodigo from filial);
	declare clicodigo_existe boolean default p_clicodigo in (select clicodigo from cliente);
    declare funcodigo_existe boolean default p_funcodigo in (select vefuncodigo from vendedor);
    declare fpcodigo_existe boolean default p_fpcodigo in (select fpcodigo from formapagamento);
    
    if filcodigo_existe is not true then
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
    
	insert into venda(vencodigo, vendata, venfilcodigo, venclicodigo, venfuncodigo, venfpcodigo)
    values(null, current_date(), p_filcodigo, p_clicodigo, p_funcodigo, p_fpcodigo);
end$$
delimiter ;


drop procedure sp_inserir_venda;

-- Inserir itemvenda
delimiter $$
create procedure sp_inserir_itemvenda(p_vencodigo int, p_procodigo int, p_itvqtde int)
begin
	declare vencodigo_existe boolean default p_vencodigo in (select vencodigo from venda);
	declare procodigo_existe boolean default p_procodigo in (select procodigo from produto);
    
    if vencodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Venda inexistente';
    end if;
    
	if procodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto inexistente';
    end if;
    
	insert into itemvenda(itvvencodigo, itvprocodigo, itvqtde)
    values(p_vencodigo, p_procodigo, p_itvqtde);
end$$
delimiter ;

use bd_2026_lab;
show procedure status;

drop procedure sp_inserir_itemvenda;

-- Diminuir saldosp_q18
delimiter $$
create procedure sp_diminuir_saldo(p_procodigo int, p_qtde int)
begin
	declare procodigo_existe boolean default p_procodigo in (select procodigo from produto);
    declare saldo_atual int default (select prosaldo from produto where procodigo = p_procodigo);
    
    if procodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto inexistente';
    end if;
    
    if saldo_atual <= 0 then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto sem saldo';
    end if;
    
    update produto
    set prosaldo = (prosaldo - p_qtde)
    where procodigo = p_procodigo;
end$$
delimiter ;

drop procedure sp_diminuir_saldo;

desc venda;
desc itemvenda;
desc produto;

-- sp_inserir_venda(p_filcodigo int(11), p_clicodigo int(11), p_funcodigo int(11), p_fpcodigo smallint(5))
-- sp_inserir_itemvenda(p_vencodigo int(11), p_procodigo int(11), p_itvqtde int(11))
-- sp_diminuir_saldo(p_procodigo int(11), p_qtde int)

-- Consultar saldo
delimiter $$
create procedure sp_consultar_saldo(p_procodigo int)
begin
	declare v_existe_produto boolean default (select count(*) from produto where procodigo = p_procodigo);
    if v_existe_produto then
		select prosaldo
        from produto
        where procodigo = p_procodigo;
	else
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto inexistente';
    end if;
end$$
delimiter ;

-- Procedure contendo uma transação
delimiter $$
create procedure sp_registrar_venda(p_procodigo int, p_clicodigo int, p_fpcodigo int, p_filcodigo int, p_funcodigo int, p_qtde int)
begin
	-- inicia transação
	start transaction;
    -- insere registro de venda
	call sp_inserir_venda(p_filcodigo, p_clicodigo, p_funcodigo, p_fpcodigo);
    -- insere registro de itens vendidos
	call sp_inserir_itemvenda((select max(vencodigo) from venda), p_procodigo, p_qtde);
	
    -- interrompe transação e faz rollback caso saldo seja insuficiente para venda
	if (select prosaldo from produto where procodigo = p_procodigo) < p_qtde then
		rollback;
		select 'Saldo insuficiente para venda' resp;
	end if;
	
    -- decrementa saldo do produto vendido
	call sp_diminuir_saldo(p_procodigo, p_qtde);
    -- grava alterações da transação no banco de dados
	commit;
end$$
delimiter ;

drop procedure sp_registrar_venda;

select * from itemvenda where itvvencodigo = (select max(itvvencodigo) from itemvenda);

drop trigger tg_ajusta_saldo;

call sp_registrar_venda(2, 666, 1, 1, 2, 3);

select *
from vendedor;

select venfuncodigo
from venda
where venfuncodigo not in (select funcodigo from funcionario);

show triggers;