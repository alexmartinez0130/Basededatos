-- crear base de datos 
create database comercializadora ;
go

-- utilizar la base de datos 
use comercializadora;
go

-- tabla producto 
create table producto (
	producto_id char (5) not null ,
	fabricante_id char(3) not null,
	descripcion varchar (40) not null,
	precio decimal (10,2) not null,
	existencia int not null
	constraint pk_producto
	primary key (producto_id, fabricante_id),
	constraint uq_producto_descripcion
	unique (descripcion),
	constraint ck_producto_precio
	check(precio>0.0),
	constraint ck_producto_existencia
	check (existencia between 1 and 100)
);
go