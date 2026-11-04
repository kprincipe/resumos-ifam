/*	Questão 1
*
* 	Receber 2 códigos de clientes (parâmetros), contar o número de consoantes dos respectivos
* 	clientes e retornar o nome completo e nome do bairro do cliente que tenha o maior número.
* 	Validar os 2 códigos, que devem existir e não podem ser iguais. É possível que 2 clientes
* 	diferentes possuam o mesmo número de consoantes.
*/

delimiter $$
create procedure sp_q1(p_clicodigo1 int, p_clicodigo2 int)
begin
	declare v_codigo1_existe boolean default (select count(*) from cliente where clicodigo = p_clicodigo1);
    declare v_codigo2_existe boolean default (select count(*) from cliente where clicodigo = p_clicodigo2);
    
    declare v_caractere char;
											
	declare v_contador int default 0;
	declare v_tam_clinome1 int default 0;
	declare v_tam_clinome2 int default 0;
    
    declare v_qtde_consoantes_cli1, v_qtde_consoantes_cli2 int default 0;
	
    declare p_clinome1 varchar(60) default '';
    declare p_clinome2 varchar(60) default '';
    
    select clinome, length(clinome) into p_clinome1, v_tam_clinome1 from cliente where clicodigo = p_clicodigo1;
    select clinome, length(clinome) into p_clinome2, v_tam_clinome2 from cliente where clicodigo = p_clicodigo2;
    
    if v_codigo1_existe and v_codigo2_existe then
		if p_clicodigo1 = p_clicodigo2 then
			select "Códigos não podem ser iguais" resp;
        else
			while v_contador < v_tam_clinome1 do
				set v_caractere = substring(p_clinome1, v_contador, 1);
				if v_caractere not in ("a", "e", "i", "o", "u", " ") then
					set v_qtde_consoantes_cli1 = v_qtde_consoantes_cli1 + 1;
				end if;
				
				set v_contador = v_contador + 1;
			end while;
			
			set v_contador = 0;
			
			while v_contador < v_tam_clinome2 do
				set v_caractere = substring(p_clinome2, v_contador, 1);
				if v_caractere not in ("a", "e", "i", "o", "u") then
					set v_qtde_consoantes_cli2 = v_qtde_consoantes_cli2 + 1;
				end if;
				
				set v_contador = v_contador + 1;
			end while;
			
			if v_qtde_consoantes_cli1 > v_qtde_consoantes_cli2 then
				select clinome "Nome", bainome "Bairro"
				from cliente
				inner join bairro on baicodigo = clibaicodigo
				where clicodigo = p_clicodigo1;
			else
				select clinome "Nome", bainome "Bairro"
				from cliente
				inner join bairro on baicodigo = clibaicodigo
				where clicodigo = p_clicodigo2;
			end if;
        end if;
	else
		select "Codigo inexistente" resp;
    end if;
end$$
delimiter ;

call sp_q1(1, 1);

/*	Questão 2
*
*	Inverter uma string qualquer passada como parâmetro.
*	Exemplo: call sp_inverte_string(‘Banco de Dados’)
*	resulta em: sodaD ed ocnaB
*/

delimiter $$
create procedure sp_q2(p_str varchar(60))
begin
	declare v_caractere char default '';
    declare v_contador int default length(p_str);
    declare v_str_invertida varchar(60) default '';
    
    while v_contador > 0 do
		set v_caractere = substring(p_str, v_contador, 1);
        -- Por algum motivo, sem explicitamente adicionar o espaço não funciona.
        if v_caractere = ' ' then
			set v_str_invertida = concat(v_str_invertida, ' ');
        else
			set v_str_invertida = concat(v_str_invertida, v_caractere);
        end if;
        set v_contador = v_contador - 1;
    end while;
    
    select v_str_invertida resp;
end$$
delimiter ;

select reverse("Banco de Dados");
call sp_q2("Banco de Dados");

/*	Questão 3
*	
*	Detectar que em uma string passada como parâmetro, existem repetições de caracteres, e nesse
*	caso, retornar somente 1 deles (eliminar repetição).
*/

delimiter $$
create procedure sp_q3(p_texto varchar(60))
begin
	declare v_caractere_temp, v_caractere_anterior char default '';
    declare v_contador, v_tam_texto int default 0;
    
    declare v_resultado varchar(60) default '';
    
    set v_tam_texto = length(p_texto);
    while v_contador <= v_tam_texto do
		set v_caractere_temp = substring(p_texto, v_contador, 1);
        
        if not v_caractere_temp = v_caractere_anterior then
			if v_caractere_temp = ' ' then
				set v_resultado = concat(v_resultado, ' ');
			else
				set v_resultado = concat(v_resultado, v_caractere_temp);
			end if;
        end if;
        
		set v_contador = v_contador + 1;
        set v_caractere_anterior = v_caractere_temp;
    end while;
    
    select v_resultado resp;
end$$
delimiter ;

drop procedure sp_q3;
call sp_q3("BBaannco de Daadoss");

/*	Questão 4
*	
*	Implemente a função f_capital(), que deve fazer o seguinte:
*		a. Caso encontre uma letra minúscula no início de uma string ou após um espaço, deve
*		trocar pela mesma letra maiúscula;
*
*		b. Caso encontre uma letra maiúscula no meio de uma palavra, deve trocar por
*		minúscula.
*/

delimiter $$
create function f_capital(p_texto varchar(100)) returns varchar(100)
begin
	declare v_tam_texto int default length(p_texto);
    declare v_contador int default 2;
    declare v_primeiro_caractere char default left(p_texto, 1);
    declare v_caractere_temp char default '';
    declare v_resultado varchar (100) default p_texto;
    
    if ascii(v_primeiro_caractere) >= 97 and ascii(v_primeiro_caractere) <= 122 then
		set v_resultado = concat(char(ascii(v_primeiro_caractere) - 32));
	else
		set v_resultado = v_primeiro_caractere;
    end if;
    
    while v_contador <= v_tam_texto do
		set v_caractere_temp = substring(p_texto, v_contador, 1);
        
        if ascii(v_caractere_temp) >= 65 and ascii(v_caractere_temp) <= 90 then
			set v_resultado = concat(v_resultado, char(ascii(v_caractere_temp) + 32));
		else
			if v_caractere_temp = ' ' then
				set v_resultado = concat(v_resultado, ' ');
            else
				set v_resultado = concat(v_resultado, v_caractere_temp);
			end if;
        end if;
        
        set v_contador = v_contador + 1;
    end while;
    
    return v_resultado;
end$$
delimiter ;

drop function f_capital;
select f_capital('bAnCO DE daDoS') resp;

/*	Questão 5
*
*	Implemente a função f_meu_locate(), sendo que a nossa vai retornar todas as posições que
*	ocorrem em determinada STRING. Lembre que “string” pode ter 1 ou n posições.
*/

delimiter $$
create function f_meu_locate(p_busca varchar(100), p_string varchar(100)) returns varchar(100)
begin
	declare v_contador int default 0;
    declare v_ocorrencias varchar(100) default '';
    declare v_string_tam int default length(p_string);
    declare v_busca_tam int default length(p_busca);
    
    declare v_busca_temp varchar(100) default '';
    
	while v_contador <= v_string_tam do
		set v_busca_temp = substring(p_string, v_contador, v_busca_tam);
        
        if v_busca_temp = p_busca then
			set v_ocorrencias = concat(v_ocorrencias, v_contador, ',');
        end if;
        
        set v_contador = v_contador + 1;
    end while;
    
    return v_ocorrencias;
end$$
delimiter ;

drop function f_meu_locate;
select f_meu_locate('de', 'banco de dados de um departamento') resp;

/*	Questão 6
*
*	Implemente uma função que retorne o número de ocorrências de determinado caractere em
*	qualquer string. Funções permitidas: substring(), length() e concat().
*/

delimiter $$
create function f_ocorrencias(p_caractere char, p_texto varchar(100)) returns int
begin
	declare v_ocorrencias int default 0;
    declare v_contador int default 0;
    declare v_tam int default length(p_texto);
    
    declare v_temp char default '';
    
    while v_contador <= v_tam do
		set v_temp = substring(p_texto, v_contador, 1);
        
        if v_temp = p_caractere then
			set v_ocorrencias = v_ocorrencias + 1;
        end if;
        
        set v_contador = v_contador + 1;
    end while;
    
    return v_ocorrencias;
end$$
delimiter ;

select f_ocorrencias('a', 'aaaapoaidpoawjd') resp;

/*	Questão 7
*
*	Implemente uma função de limpeza de caracteres inválidos. Deve procurar pelos seguintes
*	caracteres: ( ) / \ + $ % - @ _ ! * e caso encontre, simplesmente os retire do texto.
*/

delimiter $$
create function f_limpar(p_texto varchar(100)) returns varchar(100)
begin
    declare v_contador int default 0;
    declare v_tam int default length(p_texto);
    
    declare v_temp char default '&';
    declare v_resultado varchar(100) default '';
    
    while v_contador <= v_tam do
		set v_temp = substring(p_texto, v_contador, 1);
        
        if v_temp not in ('(', ')', '/', '\\', '+', '$', '%', '-', '@', '_', '!', '*') then
			if v_temp = ' ' then
				set v_resultado = concat(v_resultado, ' ');
            else
				set v_resultado = concat(v_resultado, v_temp);
			end if;
        end if;
        
        set v_contador = v_contador + 1;
    end while;
    
    return v_resultado;
end$$
delimiter ;

drop function f_limpar;
call f_limpar("Ban!@c!o d**e d!@_ad_os");

/*	Questão 8: duplicata da questão 4

