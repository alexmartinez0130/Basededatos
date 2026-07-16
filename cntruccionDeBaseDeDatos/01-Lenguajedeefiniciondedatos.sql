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


create database empresa_patito;
go

use empresa_patito;
go 

--- primera froma de contruccion (no utilizar en el futuro)-------------------------
create table producto (
	producto_id int identity (1,1) primary key,
	nombre varchar (20) not null unique,
	descripcion varchar (80),
	precio decimal (10,2) not null check (precio>0.0),
	existencia int not null check (existencia>0 and existencia<=100),
	activo bit not null default 1,
	tipo char (1) not null check (tipo = 'r' or tipo = 'p')
);
go 

drop table producto 

--- segunda forma de construccion (restriccion por columna)--------------------

create table producto (
	producto_id int identity (1,1)
	constraint pk_producto
	primary key,
	nombre varchar (20) not null 
	constraint uq_producto_nombre
	unique,
	descripcion varchar (80),
	precio decimal (10,2) not null 
	constraint ck_producto_precio
	check (precio>0.0),
	existencia int not null
	constraint ck_producto_existencia
	check (existencia between 1 and 100),
	activo bit not null 
	constraint df_producto_activo
	default 1,
	tipo char (1) not null 
	constraint ck_producto_tipo
	check (tipo in ('r', 'p'))
);
go

drop table producto

---  tercer forma de creacion  (definicion al final)-----------------------------

create table producto (
	producto_id int identity (1,1),
	nombre varchar (20) not null,
	descripcion varchar (80),
	precio decimal (10,2) not null ,
	existencia int not null,
	activo bit not null 
	constraint df_producto_activo
	default 1,
	tipo char (1) not null 
	constraint pk_producto
	primary key (producto_id),
	constraint uq_producto_nombre
	unique (nombre),
	constraint ck_producto_precio
	check (precio>0.0),
	constraint ck_producto_existencia
	check (existencia between 1 and 100),
	constraint ck_producto_tipo
	check (tipo in ('r', 'p'))
);
go

insert into producto 
values ('pit' , 'corriente', 12.50,99,default ,'p');

insert into producto 
values ('pit' , 'corriente', 12.50,99,default ,'r');

insert into producto (nombre , precio,existencia, tipo)
values ('pit' , 'corriente', 12.50,99 ,'p');


select *
from producto;

---- restriccion foreing key (integridad referencial)-------------------

create table provedor (
	provedor_id int not null identity (1,1),
	empresa varchar (20) not null ,
	limite_credito numeric (10,2) not null,
	activo bit not null
	constraint df_provedor_activo
	default 1,
	created_at datetime2 not null
	constraint df_provedor_created_at
	default sysdatetime (),
	update_at datetime2 not null
	constraint df_provedor_update_at
	default sysdatetime (),
	constraint pk_provedor
	primary key (provedor_id),
	constraint uq_provedor_empresa
	unique (empresa),
	constraint ck_provedor_limite_credito
	check (limite_credito between 100 and 10000)
);
go

create table contacto_provedor(
	contacto_id int identity (1,1)
	constraint pk_contacto_provedor
	primary key,
	nombre varchar (30) not null,
	apellido_paterno varchar (15) not null,
	apellido_materno varchar (15) null ,
	telefono varchar (18) not null,
	provedor_id int not null ,
	constraint fk_contacto_provedor_provedor
	foreign key (provedor_id)
	references provedor (provedor_id)
);
go

insert into provedor (empresa , limite_credito)
values ('cocacola', 100),
	   ('pepsi', 100),
	   ('bimbo', 100);

insert into contacto_provedor(nombre , apellido_paterno, apellido_materno, telefono,provedor_id)
values ('luis', 'agilar' , 'grande' , '98989',1);

	   select *
	   from provedor;

select SYSDATETIME()

select *
from contacto_provedor;

truncate table contacto_provedor;

drop table contacto_provedor;
drop table producto
drop table provedor


----------------------------------------------------

create table provedor (
	provedor_id int not null,
	empresa varchar (20) not null ,
	limite_credito numeric (10,2) not null,
	activo bit not null
	constraint df_provedor_activo
	default 1,
	created_at datetime2 not null
	constraint df_provedor_created_at
	default sysdatetime (),
	update_at datetime2 not null
	constraint df_provedor_update_at
	default sysdatetime (),
	constraint pk_provedor
	primary key (provedor_id),
	constraint uq_provedor_empresa
	unique (empresa),
	constraint ck_provedor_limite_credito
	check (limite_credito between 100 and 10000)
);
go


create table contacto_provedor(
	contacto_id int identity (1,1)
	constraint pk_contacto_provedor
	primary key,
	nombre varchar (30) not null,
	apellido_paterno varchar (15) not null,
	apellido_materno varchar (15) null ,
	telefono varchar (18) not null,
	provedor_id int  ,
	constraint fk_contacto_provedor_provedor
	foreign key (provedor_id)
	references provedor (provedor_id)
	on delete no action 
	on update no action
);
go

drop table contacto_provedor

insert into provedor (provedor_id, empresa , limite_credito)
values (1,'cocacola', 100),
	   (2,'pepsi', 100),
	   (3, 'bimbo', 100);

	   select *
	   from provedor 

insert into contacto_provedor (nombre , apellido_paterno, apellido_materno,telefono,provedor_id)
values ('arcadia ', 'puerco' , 'rosa' ,'13344' ,1 );

select *from 
contacto_provedor

---- eliminar el padre con no action (eleminio hijos y despues padre)

delete from contacto_provedor 
where provedor_id=1;

delete from provedor 
where provedor_id=1;

-- ALTER TABLE 




----TODO: se debe revisar el ON UPDATE NO ACTION Y LAS DEMAS  INTEGRANTES REFERENCES 

