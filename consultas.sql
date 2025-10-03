/*Entendiendo los datos
Pregunta: ¿Qué datos contiene la tabla a analizar?*/
SELECT * FROM tickets LIMIT 100;
/*VENTAS Y TENDENCIA*/
/*Visión General de Ventas Totales
Pregunta 1: ¿Cuál es el ingreso total generado por el negocio?*/
SELECT SUM(precio_total) AS ingreso_total FROM tickets;
/*Tendencias de Ventas en el Tiempo
Pregunta 2: ¿Cómo ha sido la tendencia de ingresos mensuales?*/
SELECT strftime('%Y-%m',fecha) as mes, SUM(precio_total) AS ingreso_mensual FROM tickets GROUP BY mes ORDER BY mes;
/*PRODUCTOS Y SECCIONES*/
/*Análisis por Departamento y Sección
Pregunta 3: ¿Cuál es el rendimiento de cada departamento en términos de ventas?*/
SELECT id_departamento as departamento, sum(precio_total) as ventas_departamento FROM tickets GROUP BY id_departamento ORDER BY ventas_departamento DESC;
/*Pregunta 4: ¿Cómo se distribuyen las ventas entre las diferentes secciones?*/
SELECT id_seccion as seccion, SUM(precio_total) as ventas_seccion from tickets GROUP BY seccion ORDER BY ventas_seccion DESC; 
/*Análisis de Productos
Pregunta 5: ¿Cuáles son los 10 productos más vendidos en cantidad?*/
SELECT nombre_producto as producto, SUM(cantidad) as numero_ventas FROM tickets GROUP BY nombre_producto ORDER BY numero_ventas desc LIMIT 10;
/*Pregunta 6: ¿Qué 10 productos generan más ingresos?*/
SELECT nombre_producto as producto, sum(precio_total) as ingresos FROM tickets GROUP BY producto ORDER BY ingresos DESC LIMIT 10;
/*CLIENTES Y PEDIDOS*/
/*Comportamiento de los Clientes*/
/*Análisis de Pedidos
Pregunta 7: ¿Quiénes son los 20 clientes que más compran en términos de ingresos?*/
SELECT id_cliente as cliente, sum(precio_total) as gastos FROM tickets GROUP BY cliente ORDER BY gastos DESC LIMIT 20;
/*Pregunta 8: ¿Cuál es la compra media por cliente?*/
SELECT avg(gastos) as ticket_medio FROM (
	SELECT id_cliente as cliente, SUM(precio_total) gastos FROM tickets GROUP BY cliente);
/*Análisis de Pedidos
Pregunta 9: ¿Cuántos pedidos totales se han realizado?*/
SELECT COUNT(id_pedido) as pedidos_totales from (
	SELECT id_pedido  FROM tickets GROUP BY id_pedido);
select count(distinct id_pedido) as total_pedidos from tickets;
/*Pregunta 10: ¿Cuál es el valor promedio por pedido?*/
SELECT avg(pedido) as pedido_medio from (
	SELECT id_pedido, sum(precio_total) as pedido  FROM tickets GROUP BY id_pedido);