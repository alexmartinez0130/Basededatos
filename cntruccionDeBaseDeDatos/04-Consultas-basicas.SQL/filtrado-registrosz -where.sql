/*========================================================

SQL-DQL EN SQL SERVER

ARCHIVO:04-FILTRADO-REGISTROS-WHERE.SQL

DESCRIPCION :recuperar unicamente las filas que cumplen determinados condicio nes mediante la clausula where 


=========================================================*/

/* 
SINTAXIS GENERAL :

SELECT 
	 columna_1
	 columna_2
	 columna_n
FROM tabla 
WHERE condicion ;

ORDEN SINTACTICO (CONSULTAS )

SELECT 
FROM 
JOIN / ON 
WHERE 
GROUP BY 
HAVING 
ORDER BY 

ORDEN DE EJECUCION 

FROM / JOIN 
WHERE 
GROUP BY 
HAVING  
SELECT
DISTINCT 
ORDER BY 
TOP 
*/


-- seleccionar los datos de los clientes dondee su numero del cliente sea 25

SELECT 
	c.id_cliente AS numero_cliente ,
	CONCAT(c.nombre,'',
		   c.apellido_materno,'',
		   c.apellido_materno) AS nombre_completo,
		   c.correo
FROM clientes AS c
WHERE c.id_cliente = 25;

-- seleccionar todas las categorias que sean de computo 

SELECT 
	ca.id_categoria,
	ca.nombre
FROM categorias  AS ca
WHERE ca.nombre ='CÓMPUTO'

-- seleccionar los datos  del cliente 1 

-- seleccionar lo sdatos de los clientes que no pertenecedn al departemento 1 

--  sellecionar los productos cullo pprecio sea superior a $490 

-- seleccionar los productos con  existencia critica inferior a 10 unidades 

-- seleccinar los empleados con salario de 30000 y  mas 

-- seleccionar todas las ventas realizadas el 24 de diciembre de 2025
-- manejo de fechas 
-- las fechas deben de ir entre comillas y seguir el formato 

SELECT
	v.id_venta,
	v.fecha,
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha = '2025-12-24'

SELECT
	v.id_venta,
	v.fecha,
	YEAR (v.fecha )AS año,
	MONTH (v.fecha) AS mes,
	DAY (v.fecha ) AS dia ,
	FORMAT(v.fecha, 'MMMM') AS mes_en_ingles ,
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha = '2025-'