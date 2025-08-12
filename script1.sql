-- Tabelas com os usuários do BD
select * from mysql.user;

-- tabelas com as permissões dos usuários
select * from mysql.tables_priv;

-- Cria os usuários

create user  joao identified by '1234';
create user  maria identified by '1234';
create user  jose identified by '1234';

-- mostra as permissões dos usuários
show grants for joao;

-- refresh das permissões
flush privileges;

grant select, insert on northwind.orders to maria;
grant select, update, delete, insert on northwind.products to jose;

-- adicionando permissão de select e update para o joao
grant select on northwind.customers to joao;
grant update on northwind.customers to joao;
revoke update on northwind.customers from joao;

revoke all privileges on northwind.customers from joao;

-- Alterando senha do usuário
alter user joao identified by '4321';

-- Deletar usuário
drop user joao;
