use bd2026;

desc grupoproduto;

-- Transações

/*
	Propriedade ACID
    A-tomicidade
    C-onsistência
    I-solamento
    D-urabilidade
*/

/*
	Criar tabela funcionariocomissao
*/

create table funcionariocomissao(
	fcfuncodigo int not null,
    fcanomes varchar(6) not null,
    fcvalor decimal(6,2) not null,
    key `fcfuncodigo` (`fcfuncodigo`),
    constraint fk_funcodigo
    foreign key (`fcfuncodigo`) references `funcionario`(`funcodigo`)
);

show create table funcionario;

select * from funcionariocomissao;
show procedure status;

-- Inserir venda
delimiter $$
create procedure sp_inserir_venda(p_filcodigo int(11), p_clicodigo int(11), p_funcodigo int(11), p_fpcodigo smallint(5))
begin
	declare filcodigo_existe boolean default p_filcodigo in (select filcodigo from filial);
	declare clicodigo_existe boolean default p_clicodigo in (select clicodigo from cliente);
    declare funcodigo_existe boolean default p_funcodigo in (select funcodigo from funcionario);
    declare fpcodigo_existe boolean default p_fpcodigo in (select fpcodigo from formapagamento);
    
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
    
	insert into venda(vencodigo, vendata, venfilcodigo, venclicodigo, venfuncodigo, venfpcodigo)
    values(null, current_date(), p_filcodigo, p_clicodigo, p_funcodigo, p_fpcodigo);
    
    
end$$
delimiter ;

drop procedure sp_inserir_venda;

use bd2026;

select *
from venda
where left(vendata, 4) = 2026;

-- Error Code: 1452 Cannot add or update a child row: a foreign key constraint fails (`bd2026`.`venda`, CONSTRAINT `venda_ibfk_3` FOREIGN KEY (`venfuncodigo`) REFERENCES `vendedor` (`vefuncodigo`))


select count(*)
from cliente
where clicodigo = 1000;

drop procedure sp_inserir_venda;
call sp_inserir_venda(1, 5, 2, 5);

show create table venda;

desc venda;

ALTER TABLE venda MODIFY COLUMN vencodigo INT NOT NULL AUTO_INCREMENT;

select * from filial;
select * from cliente;
select * from funcionario;
select * from formapagamento;

SELECT venfuncodigo, funcodigo
FROM venda
left JOIN funcionario ON funcodigo = venfuncodigo
WHERE funcodigo IS NULL;

desc cliente;
insert into cliente(clicodigo, clisexo, clirendamensal, clinome, clibaicodigo, clifone, cliestcodigo, clidtcadastro, clidtdesativacao)
values(100, 'F', 2300, 'Teste da Silva', 1, 1234567890, 1, current_date(), null);

-- Inserir itemvenda
delimiter $$
create procedure sp_inserir_itemvenda(sp_vencodigo int(11), sp_procodigo int(11), sp_itvqtde int(11))
begin
	declare vencodigo_existe boolean default sp_vencodigo in (select vencodigo from venda);
	declare procodigo_existe boolean default sp_procodigo in (select procodigo from produto);
    
    if vencodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Venda inexistente';
    end if;
    
	if procodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto inexistente';
    end if;
    
	insert into itemvenda(itvvencodigo, itvprocodigo, itvqtde)
    values(sp_vencodigo, sp_procodigo, sp_itvqtde);
end$$
delimiter ;

drop procedure sp_inserir_itemvenda;

call sp_inserir_itemvenda(1, 1123, 1123);

select * from itemvenda;

-- Diminuir saldo
delimiter $$
create procedure sp_diminuir_saldo(sp_procodigo int(11), sp_qtde int)
begin
	declare procodigo_existe boolean default sp_procodigo in (select procodigo from produto);
    declare saldo_atual int default (select prosaldo from produto where procodigo = sp_procodigo);
    
    if procodigo_existe is not true then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto inexistente';
    end if;
    
    if saldo_atual <= 0 then
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto sem saldo';
    end if;
    
    update produto
    set prosaldo = (prosaldo - sp_qtde)
    where procodigo = sp_procodigo;
end$$
delimiter ;

drop procedure sp_diminuir_saldo;

select *
from produto
where procodigo = 1;

call sp_diminuir_saldo((select max(procodigo) from produto), 2);

