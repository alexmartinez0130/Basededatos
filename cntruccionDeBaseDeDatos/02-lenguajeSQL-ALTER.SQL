create database bdejemplo;
go

use bdejemplo;
go

-- alter table
create table alumno (
	alumno_id int not null identity (1,1),
	nombre varchar (20) not null,
	apellido_paterno varchar(15) not null,
	apellido_materno varchar (15)  null
);

--- agregar columna 

alter table alumno 
add telefono varchar (20);

-- agreagr columnas 

alter table alumno 
add
curp char (18), 
rfc char (13) not null;
go

-- modifircar campo 
alter table alumno
alter  column 
telefono varchar (30);
go 

-- restriciciones 
-- primary key 
alter table alumno 
add constraint pk_alumno 
primary key (alumno_id);

-- foreign key 

create table carrera(
	carrera_id int not null identity (1,1),
	nombre varchar (30) not null
);
go 

alter table carrera 
add constraint pk_carrera
primary key (carrera_id);


alter table alumno
add carrera_id int not null;
go

alter table alumno 
add constraint fk_alumno_carrera
foreign key (carrera_id)
references carrera(carrera_id)
on delete cascade 
on update no action;


-- check 
alter table alumno 
add edad int not null;


alter table alumno
add constraint ck_alumno_edad
check (edad>0);

alter table alumno 
add constraint ck_alumno_telefono
check (telefono LIKE '[0-9][0-9][0-9]-[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]');


insert into carrera 
values ('tecnologias de informacion' );

insert into alumno
values ('monico toribio','cervantes',  'chimbo', '773-234-2345','cnsdjkb', 'sdqwsqwdc', 1, 18);

select *from alumno;


delete from alumno;
--restricicon default
alter table alumno 
add activo bit not null;

alter table alumno 
add constraint  df_alumno_activo
default 1
for activo;

-- unique 
alter table carrera 
add constraint uq_carrera_nombre
unique (nombre);

--eliminar restricciones 
-- restriccion fk
alter table alumno 
drop constraint fk_alumno_carrera;

-- eliminar pk
alter table alumno 
drop constraint pk_alumno;

alter table carrera
drop constraint pk_carrera;

-- eliminar check
alter table alumno
drop constraint ck_alumno_edad;

alter table alumno
drop constraint ck_alumno_telefono;

--eliminar  unique 
alter table carrera 
drop constraint uq_carrera_nombre;

--eliminar una columna
alter table alumno
drop column carrera_id;

-- drop (elimina objetos de la base de datos completos tables,views,stored procedures, triggers,bd)

drop table alumno;
drop table carrera;

--- eliminar la base de datos 
use master;
go

if DB_id('bdejemplo') is not null
begin 
	drop database bdejemplo;
end 