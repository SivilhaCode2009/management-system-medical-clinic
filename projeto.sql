create database clinica;
use clinica;

-- tabelas

create table paciente (
    id_paciente int auto_increment primary key,
    nome varchar(100) not null,
    cpf varchar(14) not null unique,
    telefone varchar(20),
    email varchar(100),
    data_nascimento date
);

create table profissional (
    id_profissional int auto_increment primary key,
    nome varchar(100) not null,
    especialidade varchar(100) not null
);

create table consulta (
    id_consulta int auto_increment primary key,
    id_paciente int not null,
    id_profissional int not null,
    data_consulta date not null,
    status enum('agendada','realizada','cancelada') not null,
    valor_total decimal(10,2) not null,

    foreign key (id_paciente) references paciente(id_paciente),
    foreign key (id_profissional) references profissional(id_profissional)
);

create table atendimento (
    id_atendimento int auto_increment primary key,
    id_consulta int not null,
    anotacoes text,
    procedimentos text,
    prescricao text,

    foreign key (id_consulta) references consulta(id_consulta)
);

create table pagamento (
    id_pagamento int auto_increment primary key,
    id_consulta int not null,
    valor decimal(10,2) not null,
    data_pagamento date,
    forma enum('avista','parcelado') not null,

    foreign key (id_consulta) references consulta(id_consulta)
);

-- insert's

insert into paciente (nome, cpf, telefone, email) values
('Joao', '483.729.156-02', '(11) 91234-5678', 'joao@gmail.com'),
('Maria', '927.154.368-77', '(12) 99876-5432', 'maria@gmail.com'),
('Pedro', '615.893.247-55', '(21) 98765-4321', 'pedro@gmail.com'),
('Ana', '804.362.915-91', '(31) 97654-3210', 'ana@gmail.com'),
('Lucas', '359.741.826-40', '(41) 96543-2109', 'lucas@gmail.com');

insert into profissional (nome, especialidade) values
('Carlos', 'cardiologia'),
('Fernanda', 'dermatologia'),
('Paulo', 'ortopedia'),
('Julia', 'pediatria'),
('Roberto', 'neurologia');

insert into consulta (id_paciente, id_profissional, data_consulta, status, valor_total) values
(1, 1, '2026-04-10', 'realizada', 200.00),
(2, 2, '2026-04-11', 'agendada', 300.00),
(3, 3, '2026-04-12', 'cancelada', 150.00),
(4, 4, '2026-04-13', 'realizada', 180.00),
(5, 5, '2026-04-14', 'agendada', 120.00);

insert into atendimento (id_consulta, anotacoes, procedimentos, prescricao) values
(1, 'dor no peito', 'eletrocardiograma', 'atenolol'),
(2, 'alergia na pele', 'exame dermatologico', 'hidrocortisona'),
(4, 'febre infantil', 'avaliacao clinica', 'paracetamol'),
(1, 'retorno do paciente', 'consulta de rotina', 'manter uso de atenolol');

insert into pagamento (id_consulta, valor, data_pagamento, forma) values
(1, 200.00, '2026-04-10', 'avista'),
(2, 150.00, '2026-04-11', 'parcelado'),
(2, 150.00, '2026-05-11', 'parcelado'),
(4, 180.00, '2026-04-13', 'avista'),
(5, 60.00, null, 'parcelado');

-- consultas 

select * from paciente
order by nome;

select * from paciente
where cpf = '483.729.156-02';

select * from consulta
where data_consulta = '2026-04-10';

select * from consulta
where status = 'cancelada'
and data_consulta between '2026-04-01' and '2026-04-30';

select * from consulta
where id_paciente = 1
order by data_consulta desc;

select sum(valor) as total_mes
from pagamento
where month(data_pagamento) = 4
and year(data_pagamento) = 2026;

select * from consulta
where id_consulta not in (
    select id_consulta from pagamento
);

select * from profissional
where id_profissional not in (
    select id_profissional from consulta
    where status = 'realizada'
    and data_consulta between '2026-04-01' and '2026-04-30'
);

select id_paciente, count(*) as total_consultas
from consulta
where status = 'realizada'
and data_consulta >= date_sub(curdate(), interval 3 month)
group by id_paciente
order by total_consultas desc
limit 3;

select id_consulta,
       sum(valor) as total_pago,
       (select valor_total 
        from consulta 
        where consulta.id_consulta = pagamento.id_consulta) - sum(valor) as saldo
from pagamento
where forma = 'parcelado'
group by id_consulta;