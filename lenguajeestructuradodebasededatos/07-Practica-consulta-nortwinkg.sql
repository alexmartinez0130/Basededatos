-- Mostrar las ventas realizadas en Francia, brazil y belgica
-- de 10 de julio e 1996 al 31 de Diciembre de 1998, que tenga Region de Envio,
-- para los clientes VICTE, HANAR y SUPRD, y ordenados por fecha de pedido de la mas
-- cercana a la mas antigua.

SELECT 
	o.OrderID AS numero_orden,
	o.CustomerID AS cliente,
	o.ShipCountry AS lugar_envio,
	o.OrderDate AS fecha_orden,
	UPPER(FORMAT(o.OrderDate,'MMM','es-Es')) AS mes_orden,
	UPPER(FORMAT(o.OrderDate,'ddd','es-Es')) AS dia_orden,
	DATEPART(YEAR, o.OrderDate) AS año_orden,
	o.ShipRegion AS region
FROM Orders AS o
WHERE o.ShipCountry IN ('France', 'Brazil', 'Belgium')
		AND
		o.CustomerID IN ('VICTE', 'HANAR', 'SUPRD')
		AND 
		o.ShipRegion IS NOT NULL
		AND 
		o.OrderDate BETWEEN '1996-07-10' AND '1998-12-24'
	ORDER BY fecha_orden DESC;



SELECT 
	OrderID AS numero_orden,
	CustomerID AS cliente,
	ShipCountry AS lugar_envio,
	OrderDate AS fecha_orden,
	ShipRegion AS region
FROM Orders AS o
WHERE o.ShipRegion IS NOT NULL;

SELECT 
	OrderID AS numero_orden,
	CustomerID AS cliente,
	ShipCountry AS lugar_envio,
	OrderDate AS fecha_orden,
	ShipRegion AS region
FROM Orders AS o
WHERE o.ShipRegion IS NULL;



SELECT 
    o.OrderID,
    o.OrderDate,
    p.ProductName,
    od.UnitPrice
FROM Orders AS o
INNER JOIN [Order Details] AS od
    ON o.OrderID = od.OrderID
INNER JOIN Products AS p
    ON od.ProductID = p.ProductID
WHERE o.OrderDate BETWEEN '1996-07-10' AND '1998-12-24'
AND p.ProductName LIKE '%c%';

SELECT 
    o.OrderID,
    o.OrderDate,
    p.ProductName,
    od.UnitPrice
FROM Orders AS o
INNER JOIN [Order Details] AS od
    ON o.OrderID = od.OrderID
INNER JOIN Products AS p
    ON od.ProductID = p.ProductID
WHERE p.ProductName = 'chan';

SELECT 
	c.CustomerID,
	c.CompanyName,
	ContactName
FROM Customers AS c
WHERE c.CompanyName LIKE '%ta%';

