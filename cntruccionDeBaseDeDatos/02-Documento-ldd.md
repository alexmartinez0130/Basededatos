# Construccuin de base de datos con lenguaje SQL

El lenguaje SQL que significa (Structure Query Lenguaje ), se divide en cinco grendes categorias:

1. DDL (Data definition lenguaje)
2. DML (Data manipulation lenguaje)
3. DQL (Data query lenguaje)
4. DCL (Data control lenguaje - controla permisos ) - grant, revoke
5. TCL (Transaction control lenguaje - controla transacciones ) - begin transaction, commit, rollback, savepoint

## SQL-LDD

**Lenguaje de defiiniicion de datos**

Se utiliza para **crear y modificar la estructura** de una base de datos 

Con DDL trabajamos sobre los objetos de la base de datos:

- _Base de datos_
- _tablas_
- _Restricciiones_
- Vistas 
- Indices 
- Esquemas
- Store Procedures 
-  Fuctions
- Triggers

 **Comandos principales**

| Comando | Funcion |
| :--- | :--- |
| Create | Crea objetos de la base de datos |
| Alter  | Modifica objetos de la base de datos |
| Drop   | Elimina objetos de la base de datos |
| Truncate | Vacia una tabla |
| Rename | Renombrar objetos (segun el SGBD) 

## SQL-DML 

**Lenguaje de  manipulacion de datos**

Sirve para **trabajar con la informacion alamacenada**

con este lenguaje no se cambia la estructyura, si no los registros 

**comandos principales**
| Comando | Funcion |
| :--- | :--- |
| Insert | Inserta registros  |
| Update | Actualiza registros|
| Delate | Elimina registros  |

## SQL-DQL

**Lenguaje de consulta de datos**
Su funcion es **Consultar informacion**

este es probablemente el grupo mas utilizado 
 
**comando principal**

| Comando | Funcion |
| :--- | :--- |
| select | sirve para consultar informacion |

Generalmente se convina con:

- where
- order by
- group by
- having  
- join (left, rigth, inner, full, cross)
- distinct
- top/limit
- funciones de agregado (Sum , Avg, Min, Max, Count)
- Window fuctions (funciones de ventana)

## Nomenclatura para la construccuion de las base de datos(snake case)

la nomenclatura o convencion que se recomienda hoy si se busca una nomenclatura moderna portable
y  aliniada con buenas practicas en distintos motores de base de datos, la razon es que funciona de 
forma consistente en **SQL server , my sql o mariadb** , y especialmente en **posgres sql**, donde 
los identificadores sin comillas se convierten automaticamebte a minusculas . con **snake_case**
evitas problemas de mayusculas y haces que las consultas sean mas legibles.

 | OBJETO | CONVENCION | EJEMPLO |
 | :---------- | :------- | :------- |
 | Base de Datos | snake_case | control_escolar |
 | Esquema  | snake_case | ventas, rh ,seguridad |
 | Tabla   | singular en snake_case  | cliente, pedido , detalle_pedido |
 | columna | snake_case  | cliente_id, fecha_registro, correo_electronico |
 | PK | <tabla>_id | cliente_id, producto_id |
 | FK | igual que la pk referenciada | cliente_id, categoria_id |
 | tabla puente | <tabla1>_<tabla2> | alumno_curso, producto_provedor |

 ## nombrar las restricciones

 - pk_cliente
 - fk_pedido_cliente
 - uq_cliente_correo_electronico
 - ck_producto_precio
 - df_cliente_activo
 -ix_pedido_fecha

 **prefijos**

 - pk(primary key)
 - fk (foreing key)
 - uq (unique)
 - ck (check)
 - df (default)
 - ix (index)

 
 ## ALETER TABLE 

 PERMITE MODDIFICAR UNA TABLA EXISTENTE 
  
puede :

- agregar columnas
- eliminar columnas 
- modificar columnas 
- agregar restricciones 
- eliminar restricciones 