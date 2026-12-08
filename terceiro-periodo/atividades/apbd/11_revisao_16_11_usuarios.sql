-- cria usuário sem permissões
create user 'usuario'@'localhost' identified by 'Senha123';

-- liberar acesso ao select para um usuario à tabela bairro do banco bd2026
grant select on bd2026.bairro to 'usuario'@'localhost';

-- liberar acesso ao select para um usuario à tabela bairro do banco bd2026,
-- com possibilidade de dar essa mesma permissão para algum outro usuário
grant select on bd2026.bairro to 'usuario'@'localhost' with grant option;

-- revogar acesso ao select para um usuario à tabela bairro do banco bd2026,
-- com possibilidade de dar essa mesma permissão para algum outro usuário
revoke select on bd2026.* from 'usuario'@'localhost';

-- liberar acesso ao select para um usuario à todas as tabelas do banco bd2026
grant select on bd2026.* to 'usuario'@'localhost';

flush privileges;

-- liberar todas as permissões em todas as tabelas do banco bd2026 para um usuário
grant all privileges on bd2026.* to 'usuario'@'localhost';

-- exibe permissões de um usuário
show grants for 'usuario'@'localhost';

-- exibe permissões do usuário atual
show grants for current_user();

-- cria usuário que pode acessar apenas a máquina de endereço ip '10.100.39.203'
create user 'usuario'@'10.100.39.203' identified by 'Senha_123';

-- exibe todos os usuários
select * from mysql.user;

select *
from information_schema.tables;

-- gera um código hash criptografado a partir de uma string para armazenar senhas.
-- senhas NUNCA devem ser armazenadas em texto simples, apenas criptografado.
select password('senha123');