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


-- llave foraranea recursiva 
la columna es gerente_ssn
gerente_ssn INT NULL
CONSTRAINT fk_empleado_empleado
FOREIGN KEY (gerente_ssn)
REFERENCES empleado (ssn)


/*========================= TABLA CHIDA ===============================================*/
-- crear base de datos 
CREATE DATABASE comercializadora ;
GO

-- utilizar la base de datos 
USE comercializadora;
GO

/*====================CREAR TABLA PRODUCTO =============================*/ 
CREATE TABLE producto (
	producto_id CHAR (5) NOT  NULL ,
	fabricante_id CHAR(3) NOT  NULL ,
	descripcion VARCHAR (40) NOT NULL ,
	precio DECIMAL (10,2) NOT NULL ,
	existencia INT   NOT NULL
	CONSTRAINT pk_producto
	PRIMARY KEY  (producto_id, fabricante_id),
	CONSTRAINT uq_producto_descripcion
	UNIQUE (descripcion),
	CONSTRAINT  ck_producto_precio
	CHECK(precio>0.0),
	CONSTRAINT ck_producto_existencia
	CHECK (existencia BETWEEN 1 AND 100)
);
GO

/*====================CREAR TABLA REPRESENTANTE  =============================*/ 
CREATE TABLE  representante (
	representante_id INT NOT NULL IDENTITY (1,1)
	CONSTRAINT pk_representante
	PRIMARY KEY, 
	nombre varchar (20) NOT NULL,
	apellido_paterno VARCHAR (15) NOT NULL,
	apellido_materno VARCHAR (15) NULL,
	fecha_contrato DATE NOT NULL,
	fecha_nacimiento DATE  NOT NULL,
	puesto VARCHAR (15) NOT NULL,
	cuota DECIMAL (10,2) NOT NULL
	CONSTRAINT ck_representante_cuota
	CHECK (cuota>0.0),
	venta DECIMAL (10,2)
	CONSTRAINT ck_representante_venta
	CHECK (venta>0.0),
	representante_id_jefe INT -- Foreing key recursiva o jerargica 
	CONSTRAINT fk_representante_representante
	FOREIGN KEY (representante_id_jefe)
	REFERENCES representante(representante_id),
	oficina_id INT NOT NULL, -- Foreing key de oficina
	created_at DATETIME2  NOT NULL-- Guarda todo fecha hora y segundos 
	CONSTRAINT df_representante_created_at
	DEFAULT SYSDATETIME(), -- FECHA Y HORA DEL SISTEMA 
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_representante_updated_at
	DEFAULT SYSDATETIME() 
);
GO

/*====================CREAR TABLA OFICINA  =============================*/ 

CREATE TABLE oficina(
	oficina_id INT NOT NULL,
	ciudad VARCHAR (30) NOT NULL,
	region VARCHAR (20) NOT NULL,
	objetivo DECIMAL (10,2) NOT NULL,
	venta DECIMAL (10,2) NOT NULL,
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_oficina_created_at 
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_oficina_updated_at 
	DEFAULT SYSDATETIME (),
	representante_id INT NOT NULL,-- FOREING KEY DE REPRESENTANTE 
	CONSTRAINT pk_oficina
	PRIMARY KEY (oficina_id),
	CONSTRAINT uq_oficina_ciudad
	UNIQUE (ciudad),
	CONSTRAINT ck_oficina_region
	CHECK (region IN ('ESTE', 'OESTE')),
	CONSTRAINT ck_oficina_objetivo
	CHECK (objetivo>0.0),
	CONSTRAINT ck_oficina_venta
	CHECK (venta>0.0),
	CONSTRAINT fk_oficina_representante
	FOREIGN KEY (representante_id)
	REFERENCES representante(representante_id)
);
GO

/*==================== AGREGAR LOS CAMPOS DE AUDITORIA A PRODUCTOS  =============================*/ 


ALTER TABLE producto 
ADD created_at DATETIME2 NOT NULL,
updated_at DATETIME2 NOT  NULL;
GO

ALTER TABLE producto 
ADD CONSTRAINT df_producto_created_at
DEFAULT SYSDATETIME() FOR created_at;
GO

ALTER TABLE producto
ADD CONSTRAINT df_producto_updated_at
DEFAULT  SYSDATETIME() FOR updated_at;
GO

/*==================== AGREGAR LA FOREIGN KEY A REPRESENTANTE DE OFICINA  =============================*/ 

ALTER TABLE representante 
ADD CONSTRAINT fk_representante_oficina
FOREIGN KEY (oficina_id)
REFERENCES oficina(oficina_id);
GO

/*==================== CREAR TABLA CLIENTE   =============================*/

CREATE TABLE cliente (
	cliente_id INT NOT NULL IDENTITY 
	CONSTRAINT pk_cliente
	PRIMARY KEY ,
	empresa VARCHAR (30) NOT NULL
	CONSTRAINT uq_cliente_empresa
	UNIQUE,
	limite_credito DECIMAL (10,2) NOT NULL
	CONSTRAINT ck_cliente_limite_credito
	CHECK (limite_credito BETWEEN 1000  AND 1000000),
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_cliente_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_cliente_updated_at
	DEFAULT SYSDATETIME(),
	representante_id INT NOT NULL --FOREINT KEY DE REPRESENTANTE 
	CONSTRAINT fk_cliente_representante
	FOREIGN KEY (representante_id)
	REFERENCES representante(representante_id)
);
GO

/*==================== CREAR TABLA CLIENTE   =============================*/

CREATE TABLE pedido(
	pedido_id  INT NOT NULL IDENTITY
	CONSTRAINT pk_pedido
	PRIMARY KEY,
	fecha_pedido DATE NOT NULL
	CONSTRAINT df_pedido_fecha_pedido
	DEFAULT GETDATE (),
	created_at DATETIME2 NOT NULL
	CONSTRAINT df_pedido_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT df_pedido_updated_at
	DEFAULT SYSDATETIME(),
	cliente_id INT NOT NULL
	CONSTRAINT fk_pedido_cliente
	FOREIGN KEY (cliente_id)
	REFERENCES cliente(cliente_id),
	representante_id INT NOT NULL
	CONSTRAINT fk_pedido_representante
	FOREIGN KEY (representante_id)
	REFERENCES representante(representante_id)
);
GO

/*==================== CREAR TABLA DETALLE PEDIDO   =============================*/

CREATE TABLE datalle_pedido(
	pedido_id INT NOT NULL,
	producto_id CHAR (5) NOT  NULL ,
    fabricante_id CHAR(3) NOT  NULL ,
	cantidad INT NOT NULL 
	CONSTRAINT ck_detalle_pedido_cantidad
	CHECK (cantidad>0.0),
	precio_venta DECIMAL (10,2) NOT NULL
	CONSTRAINT ck_detalle_pedido_precio_venta
	CHECK (precio_venta>0.0),
	created_at DATETIME2 NOT NULL
	CONSTRAINT ck_detalle_pedido_created_at
	DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
	CONSTRAINT ck_detalle_pedido_updated_at
	DEFAULT SYSDATETIME()
	CONSTRAINT pk_detalle_venta
	PRIMARY KEY (pedido_id, producto_id,fabricante_id),
	CONSTRAINT fk_detalle_pedido_pedido
	FOREIGN KEY (pedido_id)
	REFERENCES pedido(pedido_id),
	CONSTRAINT fk_detalle_pedido_producto
	FOREIGN KEY ( producto_id,fabricante_id)
	REFERENCES producto( producto_id,fabricante_id)
);
GO