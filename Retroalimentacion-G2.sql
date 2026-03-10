-- PASO 1
CREATE DATABASE PRODUCTOS;
-- PASO 2
USE PRODUCTOS;

CREATE TABLE PRODUCTO (
CODIGO VARCHAR (3),
NOMBRE VARCHAR (30),
PRECIO DECIMAL (6, 2),
FECHAALTA DATE,
PRIMARY KEY (CODIGO)
);

-- PASO 3
-- Introducir 3 datos de ejemplo
INSERT INTO PRODUCTO (CODIGO, NOMBRE, PRECIO, FECHAALTA) VALUES
('a01', 'afilador', 2.50, '2007-11-02'),
('s01', 'silla.mod.2A2', 20, '2007-11-03'),
('s02', 'silla.mod.XAX', 25, '2007-11-03');

-- PASO 4
-- MOSTRAR TODOS LOS DATOS 
select*from PRODUCTOS.PRODUCTO;
-- select * from PRODUCTO, 

-- PASO 5
-- MOSTRAR LOS DATOS QUE TIENE CIERTO NOMBRE 
SELECT NOMBRE FROM PRODUCTO 
WHERE NOMBRE LIKE '%afilador%';
-- SELECT * FROM PRODUCTO WHERE NOMBRE='AFILADOR';

-- PASO 6
-- MOSTRAR LOS DATOS QUE COMIENZEN POR UNA CIERTA INICIAL 
select NOMBRE from  PRODUCTO 
where NOMBRE like 'A%';
-- SELECT * FROM PRODUCTO WHERE NOMBRE LIKE 'S%';

-- PASO 7
-- VER SOLO EL NOMBRE Y EL PRECIO DE LOS QUE CUMPLEN UNA CONDICION (PRECIO >22)
select NOMBRE, PRECIO from PRODUCTO
where PRECIO > 22;

-- PASO 8
-- ver el precio medio de aquellos cuyo nombre comienze con "silla"
-- Carmen Grajeda
SELECT AVG(PRECIO) FROM PRODUCTO 
WHERE LEFT(NOMBRE, 5) = 'silla';
-- WHERE LEFT(NOMBRE, 2) = 'silla'; el numero dentro del parentesis sirve para especificar 
-- cuantos numeros despues del punto decimal 



-- PASO 9
-- modificar la estructura de la tabla para añadir un nuevo campo: "categoria"
-- Carmen Grajeda
ALTER TABLE PRODUCTO
ADD CATEGORIA VARCHAR(10);
SELECT * FROM PRODUCTO;


-- PASO 10
-- dar el valor "utensilio" a la categoria de todos los productos existenetes 
-- Carmen Grajeda
UPDATE PRODUCTO SET CATEGORIA = 'UTENSILIO';
-- ESTOY ACTUALIZANDO MI TABLA EN LA COLUMNA CATEGORIA Y INSERTAMOS LA CATEGORIA UTENSILIO 
select * from PRODUCTO;


-- modificar los productos que comienzen por la palabra "silla", para que su categoria...  "silla"
-- Carmen Grajeda
UPDATE PRODUCTO SET 
CATEGORIA = 'Silla'
where left(NOMBRE, 5)
= 'silla';

-- Ver la lista categorias (sin que aparezca datos duplicados)
-- Carmen Grajeda 


-- ver la cantidad de productos que tenemos en cada categoria 
-- Carmen Grajeda 

