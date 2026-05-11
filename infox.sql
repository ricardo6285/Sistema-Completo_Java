-- comentários
-- a linha abaixo cria um banco de dados
create database dbinfox;
-- escolhe o banco de dados a ser utilizado
use dbinfox;
-- cria uma tabela
create table tbusuarios(
iduser int primary key not null,
usuario varchar(50) not null,
fone varchar(15),
login varchar(15) not null unique,
senha varchar(15) not null
);
-- descreve a tabela
describe tbusuarios;

-- inserir dados na tabela (CRUD)
-- create -> insert
insert into tbusuarios(iduser,usuario,fone,login,senha)
values(1,'Jose de assis','9999-9999','joseassis','123456');

-- exibe os dados da tabela(CRUD)
-- read -> select
select * from tbusuarios;

insert into tbusuarios(iduser,usuario,fone,login,senha)
values(2,'Administrador','9999-9999','admin','admin');

insert into tbusuarios(iduser,usuario,fone,login,senha)
values(3,'Bill Gates','9999-9999','bill','123456');

-- modifica dados na tabela (CRUD)
-- update -> update
update tbusuarios set fone = '8888-8888' where iduser = 2;

-- apagar um registro da tabela(CRUD)
-- delete -> delete
delete from tbusuarios  where iduser = 3;

create table tbclientes(
id_cli int primary key auto_increment,
nome_cli varchar(50) not null,
end_cli varchar(100),
fone_cli varchar(50) not null,
email_cli varchar(50) not null
);

describe tbclientes;

insert into tbclientes(nome_cli,end_cli,fone_cli,email_cli)
values('Linus Torvalds','Rua tux,2015','9999-9999','linus@linux.com');

select * from tbclientes;

create table tbos(
os int primary key auto_increment,
data_os timestamp default current_timestamp,
equipamento varchar(150) not null,
defeito varchar(150) not null,
servico varchar(150),
tecnico varchar(50),
valor decimal(10,2),
id_cli int not null,
foreign key(id_cli) references tbclientes(id_cli)
);

describe tbos;

insert tbos(equipamento,defeito,servico,tecnico,valor,id_cli)
values('notbook','nao liga','troca da fonte','ricardo',87.50,1);

select * from tbos;

-- traz informacoes de dua tabela
select 
o.os,equipamento,defeito,servico,valor,
c.nome_cli,fone_cli
from tbos as o
inner join tbclientes as c
on (o.id_cli = c.id_cli);





