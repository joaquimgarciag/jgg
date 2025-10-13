-- fichero extencionSQL. Para escribir sentnencias SQL
--hay 2 tipos de sentencias sql; las que afectan a estructura y las que afectan a registros
--Estructura: acreate - alter - drop, CREAR, MODIFICAR, ELIMINAR:
-- UNA BBDD, una tabla, un campo, una vista. La vbista no ocupa espacio físico.La tabla, sí
--hay nomenclatura específica. Tabla -> campos, filas (registros)
--Sentencias que afectan a registros: SELECT, INSERT INTO - UPDATE - DELETE
-- SELECT solo en modo lectura. Los otros, son de escritura

USE Neptuno
select * from Pedidos;
-- dame solo un campo der todos los registros
select FechaPedido from Pedidos;
--dame dos campos
select FechaPedido, Destinatario from Pedidos;
--alias de un campo
select FechaPedido as Fecha, Destinatario from Pedidos;
--ordenación de registros, por defecto ascendente
select * from Pedidos order by Destinatario;
--en descendente
select * from Pedidos order by Destinatario desc;
--para ver primero un campo (destinatario) - ordenacion
select Destinatario, * from Pedidos;
select Destinatario as cliente, * from Pedidos order by Destinatario;
--ordenacion por dos campos
select  * from Pedidos order by PaísDestinatario ASC, CiudadDestinatario DESC;
--filtrado de datos
select * from Pedidos where PaísDestinatario='Alemania';
--filtrar y ordenar
select * from Pedidos where PaísDestinatario='Alemania' order by CiudadDestinatario ASC;
--el filtrado mediante OR
select * from Pedidos where PaísDestinatario='Alemania' or 
PaísDestinatario ='Francia' order by CiudadDestinatario ASC;
--el filtrado con AND
select * from Pedidos where PaísDestinatario='Alemania' and 
FechaPedido > '01/10/1996';    --noi sale, el formato es americano MM/DD/AAAA
select * from Pedidos where PaísDestinatario='Alemania' and 
FechaPedido > '10/01/1996';
--Hacer un cálculo en el sujeto. Nombres de tabla o campos con espacios en blanco necesitarían corchetes
--[sería  [Detalle de pedidos]
select *, (precioUnidad*Cantidad) as Importe from Detalles_de_pedidos; 
--trabajar con más de dos tablas. 2 opciones: Join implícito y el explícito
--el implícito solo con where. Ponmgo un alias de tabla, P
select * from Pedidos P, detalles_de_pedidos DP where P.IdPedido=dp.IdPedido;
--este es el join implicito. como el on de python
--estructuro:  con in inner join
select 
	*,
	(DP.Cantidad * dp.PrecioUnidad) as Importe
from pedidos as P 
inner join Detalles_de_pedidos as DP
	on p.IdPedido=dp.IdPedido
where P.PaísDestinatario = 'Francia';
-- se tabulan  las palabras clave: select, from, where, order by
select top100 * from Pedidos;  -- muestra los 100 primeros registros
--es la unica manera de filtrar en el sujeto
--
--
--la agrupacion en sql
select 
	sum(detalles_de_pedidos.Cantidad) as Suma_cantidad, 
	Pedidos.PaísDestinatario
from Pedidos
inner join Detalles_de_pedidos
	on pedidos.IdPedido = Detalles_de_pedidos.IdPedido
group by Pedidos.PaísDestinatario
order by Suma_cantidad desc;


--la agrupacion en sql, juntando campos
--select 
--	sum(detalles_de_pedidos.Cantidad) as Suma_cantidad, 
--	Pedidos.PaísDestinatario+' '+Pedidos.CiudadDestinatario
--from Pedidos
--inner join Detalles_de_pedidos
--	on pedidos.IdPedido = Detalles_de_pedidos.IdPedido
--group by Pedidos.PaísDestinatario+' '+Pedidos.CiudadDestinatario --da error, ojo con la nomenclatura
--order by Suma_cantidad desc;
select * from pedidos where PaísDestinatario = 'Francia';

--practica 25
select *,
	(dp.Cantidad * dp.PrecioUnidad) as Importe from Detalles_de_pedidos dp;