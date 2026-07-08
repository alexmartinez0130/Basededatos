--Construccion de bad¿se de datos con SQL-LDD (CREATE, ALTER ,DROP)

-- Crear una bsase de datos 
create database universidad;
go

--usar la base de datos 
use universidad;
go

-- crea una tabla 

create table alumno(
	alumno_id int, 
	nombre varchar(50),
	apellido_paterno varchar(25), 
	apellido_materno varchar(20),
	fecha_nacimiento date,
	correo varchar(50)
	);
go


insert into alumno
values (1, 'arcadia', 'vaca', 'del corrar' , '1978-04-23', 'alexmartine@gmail.com');

insert into alumno
values (2, 'kevin', 'cabeza', 'de borrego' , '1942-05-10', 'alexmartine@gmail.com');

select *
from alumno;

-- restricciones 
/*
las restricciones son reglas que garantican la integridad de los datos 
las mas utilizadas son :
	- primari key
	- foreing key 
	- not null
	- unique 
	- check
	- default
*/

drop table alumno;
go

--- primary key 

create table alumno(
	alumno_id int primary key,
	nombre varchar(20),
	correo varchar(50)
);
go

insert into alumno
values (1,'luis', 'coreeo@gmail.com');

insert into alumno
values (2,'luis', 'coreeo@gmail.com');

drop table alumno;
go

create table alumno(
	alumno_id int not null,
	nombre varchar(20),
	correo varchar(50),
	constraint pk_alumno
	primary key(alumno_id)
);
go

insert into alumno
values (1,'luis', 'coreeo@gmail.com');

insert into alumno
values (2,'luis', 'coreeo@gmail.com');

drop table alumno;

--primary key con identity

create table alumno(
	alumno_id int identity (1,1) primary key,
	nombre varchar(20),
	correo varchar(50),
);
go

insert into alumno
values (1,'luis', 'coreeo@gmail.com');

insert into alumno
values (2,'luis', 'coreeo@gmail.com');

select * from alumno

drop table alumno;

create table alumno(
	alumno_id int identity (1,1),
	nombre varchar(20),
	correo varchar(50),
	 Constraint pk_alumno
	 primary key (alumno_id)
);
go

-- not null 

create table profesor (
	profesor_id int not null identity(1,1),
	numero_nomina varchar (20 ) not  null,
	nombre varchar (15) not null,
	apellido_materno varchar (20) not null,
	apellido_paterno varchar (20),
	fecha_ingreso date
	constraint pk_profesor
	primary key (profesor_id)
);

insert into profesor
values ('234252367', 'luis', 'hernndez' ,null ,  '2027-05-07' );

select *
from profesor;

insert into profesor(numero_nomina,apellido_materno,nombre)
values('354325', 'ricarda' , 'aled')

-- restriccion unique 

create table categoria(
	categoria_id int not null primary key identity (1,1),
	nombre varchar (20) not null unique,
	-- el bit es 1 o 0
	activo bit not null 
);
go

insert into categoria
value (UPPER ('carnes frias'),1);

drop table categoria

create table categoria(
	categoria_id int not null identity (1,1),
	constraint pk_categoria
	primary key (categoria_id),
	nombre varchar (20) not null
	constraint uq_categoria_nombre
	unique,
	-- el bit es 1 o 0
	activo bit not null 
);
go

drop table categoria 
----------------------------------------------------

create table categoria(
	categoria_id int not null identity (1,1),
	nombre varchar (20) not null
	-- el bit es 1 o 0
	activo bit not null,
	constraint pk_categoria
	primary key (categoria_id),
	constraint uq_categoria_nombre 
	unique (nombre)
);
go

------------------------------------------------------
create table categoria(
	categoria_id int not null identity (1,1),
	nombre varchar (20) not null,
	-- el bit es 1 o 0
	activo bit not null default 1,
	constraint pk_categoria
	primary key (categoria_id), 
	constraint uq_categoria_nombre 
	unique (nombre)
);
go

insert into categoria (nombre, activo)
values ('carnes frias ',default);

select * from categoria;

insert into categoria (nombre)
values ('lacteos')

--TODO:crear las tablas de las otras dos formas 
--TODO: check
