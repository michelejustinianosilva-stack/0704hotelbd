create database hotel;

Use hotel;

create table quartos(
id_quarto int auto_increment primary key,
tipo varchar(20),
valor_diaria decimal(10,2)
);

create table hospede(
id_hospede int auto_increment primary key,
nome varchar(100)
);

create table reserva(
id_reserva int auto_increment primary key,
id_hospede int,
id_quarto int,
valor_diaria decimal(10,2),
dias int,
despesas decimal(10,2),

foreign key(id_hospede) references hospede(id_hospede),
foreign key(id_quarto) references quartos(id_quarto)
);

insert into quartos(tipo, valor_diaria)
values
('simples', 100.00),
('duplo', 180.00);

insert into hospede(nome)
values
('Joao Silva'),
('Maria Souza');

insert into reserva(id_hospede, id_quarto, valor_diaria, dias, despesas)
values
(1,1,100.00,3,300.00),
(2,2,180.00,2,360.00);

select*from quartos;

select*from hospede;

select*from reserva;

-- hoje parei aqui 4 




