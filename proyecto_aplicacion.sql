--clientes definition

CREATE TABLE clientes (
    id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    apellidos TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    provincia TEXT NOT NULL,
    saldo_actual DECIMAL(15,2) NOT NULL DEFAULT 0.0
);

-- tipos_operacion definition

CREATE TABLE tipos_operacion (
    id_tipos_operacion INTEGER PRIMARY KEY AUTOINCREMENT,
    descripcion TEXT NOT NULL UNIQUE
);

-- tipo_activo definition

CREATE TABLE tipo_activo (
    id_tipo INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL UNIQUE
);

--activo_financiero definition

CREATE TABLE activo_financiero (
    id_activo_financiero INTEGER PRIMARY KEY AUTOINCREMENT,
    id_tipo INTEGER NOT NULL,
    ticker TEXT NOT NULL,
    nombre_empresa TEXT NOT NULL,
    precio_actual DECIMAL(15,2) NOT NULL DEFAULT 0.0,
    FOREIGN KEY (id_tipo) REFERENCES tipo_activo (id_tipo)
);

-- transacciones definition

CREATE TABLE transacciones (
    id_transacciones INTEGER PRIMARY KEY AUTOINCREMENT,
    id_tipo INTEGER NOT NULL,
    id_tipos_operacion INTEGER NOT NULL,
    id_cliente INTEGER NOT NULL,
    fecha_transaccion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    importe DECIMAL(15,2) NOT NULL,
    cantidad  INTEGER,  -- NULL para movimientos de efectivo
    precio_unitario DECIMAL(15,2),  -- NULL para movimientos de efectivo
    FOREIGN KEY (id_tipo) REFERENCES tipo_activo (id_tipo),
    FOREIGN KEY (id_tipos_operacion) REFERENCES tipos_operacion(id_tipos_operacion),
    FOREIGN KEY ( id_cliente) REFERENCES clientes ( id_cliente)
);

-- datos_historicos definition

CREATE TABLE datos_historicos (
    id_cotizacion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_activo_financiero INTEGER NOT NULL,
    fecha DATE NOT NULL,
    cotizacion_apertura DECIMAL(15,4) NOT NULL,
    cotizacion_cierre DECIMAL(15,4) NOT NULL,
    cotizacion_maximo DECIMAL(15,4) NOT NULL,
    cotizacion_minimo DECIMAL(15,4) NOT NULL,
    FOREIGN KEY (id_activo_financiero) REFERENCES activo_financiero (id_activo_financiero),
    UNIQUE(id_activo_financiero, fecha)
);

-- Data
INSERT INTO clientes (id_cliente,nombre,apellidos,email,provincia,saldo_actual) VALUES
	('1','Juan','Pérez López','juan.perez@email.com','Guayas','-3052.98'),
	('2', 'María', 'González Vélez', 'maria.gonzalez@email.com', 'Pichincha', '0'),
    ('3', 'Carlos', 'Ramírez Torres', 'carlos.ramirez@email.com', 'Azuay', '1287.40'),
    ('4', 'Ana', 'Martínez Suárez', 'ana.martinez@email.com', 'Manabí', '629.75'),
    ('5', 'José', 'Morales Peña', 'jose.morales@email.com', 'Loja', '5320.00'),
    ('6', 'Luisa', 'Flores Mejía', 'luisa.flores@email.com', 'El Oro', '3891.12'),
    ('7', 'Diego', 'Vargas León', 'diego.vargas@email.com', 'Tungurahua', '0'),
    ('8', 'Sofía', 'Cedeño Rivas', 'sofia.cedeno@email.com', 'Esmeraldas', '7854.33'),
    ('9', 'Andrés', 'Palacios Dávalos', 'andres.palacios@email.com', 'Chimborazo', '1580.21'),
    ('10', 'Valentina', 'Reyes Carrión', 'valentina.reyes@email.com', 'Santo Domingo', '-4123.56');
INSERT INTO tipos_operacion (descripcion) VALUES
	 ('Ingreso de efectivo'),
	 ('Retirada de efectivo'),
	 ('Compra de valores'),
	 ('Venta de valores');   
INSERT INTO tipo_activo (nombre) VALUES
	 ('bono'),
	 ('accion'),
	 ('futuros'),
	 ('Criptos');	
INSERT INTO activo_financiero (id_activo_financiero, id_tipo,ticker,nombre_empresa,precio_actual) VALUES
	 (1,1, 'AAPL','Apple Inc.',3000),
     (2, 4, 'MSFT', 'Microsoft Corporation', 2950),
     (3, 2, 'TSLA', 'Tesla Inc.', 1800),
     (4, 3, 'AMZN', 'Amazon.com Inc.', 2600);
INSERT INTO transacciones (id_transacciones, id_tipo,id_tipos_operacion, id_cliente, fecha_transaccion,importe,cantidad,precio_unitario) VALUES
	(1,4,1,4,'2023-01-01 10:00:00',10000,NULL,NULL),
    (2, 3, 2, 1, '2023-01-02 11:30:00', 500.75, 5, 100.15),
    (3, 3, 3, 2, '2023-01-03 14:00:00', 2500.00, NULL, NULL),
    (4, 2, 1, 3, '2023-01-04 09:15:00', 120.50, 2, 60.25),
    (5, 1, 2, 5, '2023-01-05 16:45:00', 7500.00, NULL, NULL),
    (6, 2, 3, 3, '2023-01-06 10:00:00', 300.00, 10, 30.00),
    (7, 3, 1, 6, '2023-01-07 13:00:00', 15000.00, NULL, NULL), 
    (8, 2, 2, 2, '2023-01-08 17:00:00', 99.99, 1, 99.99),
    (9, 1, 3, 7, '2023-01-09 08:30:00', 4000.00, NULL, NULL),
    (10, 4, 1, 5, '2023-01-10 11:00:00', 675.25, 3, 225.08),
    (11, 1, 2, 8, '2023-01-11 15:00:00', 8200.00, NULL, NULL),
    (12, 4, 3, 9, '2023-01-12 09:45:00', 180.00, 6, 30.00),
    (13, 1, 1, 2, '2023-01-13 12:00:00', 25000.00, 1, 25000.00),
    (14, 2, 2, 10, '2023-01-14 10:30:00', 50.00, 2, 25.00),  
    (15, 1, 3, 9, '2023-01-15 09:00:00', 1200.00, NULL, NULL); 
INSERT INTO datos_historicos (id_cotizacion,id_activo_financiero,fecha,cotizacion_apertura,cotizacion_cierre,cotizacion_maximo,cotizacion_minimo) VALUES
	(1, 1, '2023-01-01',500,505,510,498),
	(2, 2, '2023-01-02', 506, 512, 515, 503),
    (3, 2, '2023-01-03', 513, 510, 518, 509),
    (4, 4, '2023-01-04', 511, 507, 513, 506),
    (5, 1, '2023-01-05', 508, 514, 516, 507),
    (6, 4, '2023-01-06', 515, 520, 522, 514),
    (7, 1, '2023-01-07', 521, 519, 524, 518),
    (8, 4, '2023-01-08', 520, 525, 527, 519),
    (9, 3, '2023-01-09', 526, 528, 530, 523),
    (10, 4, '2023-01-10', 529, 531, 534, 528);

     
-- Consultas Proyecto
	
-- Mostrar todos los clientes en la base de datos
   SELECT *
   FROM clientes c 
--Mostrar todas las transacciones de un cliente específico
   SELECT c.nombre, c.apellidos, t.*
   FROM transacciones t JOIN clientes c ON t.id_cliente=c.id_cliente 
   WHERE t.id_cliente=2
--Mostrar todos los activos financieros disponibles
   SELECT *
   FROM tipo_activo ta 
--Clasificar los clientes por saldo de mayor saldo a menor saldo
   SELECT *
   FROM clientes c 
   ORDER BY saldo_actual DESC 
/*Indicar en una consulta si un cliente es moroso o no,
con una columna denominada moroso, que devuelva ‘S’ si tienen saldo negativo o ‘N’ si tiene saldo 0 o positivo*/
  SELECT id_cliente, nombre, apellidos, saldo_actual,
         CASE WHEN saldo_actual<0 THEN 'S'
         ELSE 'N'
  END moroso
  FROM clientes c
--Encontrar el cliente que ha realizado la transacción más grande en términos de importe total 
  SELECT c.id_cliente, c.nombre, c.apellidos,max(t.importe)
  FROM transacciones t JOIN clientes c ON t.id_cliente=c.id_cliente
--Calcular el saldo total de todos los clientes
  SELECT SUM(saldo_actual) 
  FROM clientes c 
--Calcular el saldo total por provincia. 
  SELECT provincia, sum(saldo_actual) AS saldo_total	 
  FROM clientes c 
  GROUP BY provincia
--Encontrar el activo financiero más negociado.
  SELECT t.id_tipo 
      , ta.nombre 
      , COUNT(t.id_tipo) AS conteo
  FROM transacciones t 
  INNER JOIN tipo_activo ta ON t.id_tipo=ta.id_tipo 
  GROUP BY  t.id_tipo, ta.nombre
  ORDER BY conteo DESC LIMIT 1


-- Parte 5

-- Actualizar el precio de APPL a su precio actual
UPDATE activo_financiero
SET precio_actual=215.20
WHERE id_activo_financiero=1;



-- Eliminar la ultima transaccion porque es erronea
DELETE FROM transacciones
WHERE id_transacciones=14;


--- Clientes Morosos
create table clientes_morosos as 
with operaciones_ingreso_retiro as (
select 
c.id_cliente ,
c.nombre,
c.apellidos,
case 
	when tyo.id_tipos_operacion =1	then t.importe
	when tyo.id_tipos_operacion =2	then t.importe * -1
end as valor_operacion

from clientes c
inner join transacciones t 
on c.id_cliente = t.id_cliente
inner join tipos_operacion tyo
on t.id_tipos_operacion = tyo.id_tipos_operacion
)
select
id_cliente, 
nombre, 
apellidos,
sum(valor_operacion) as total_operacion
from operaciones_ingreso_retiro 
group by id_cliente, nombre, apellidos
having total_operacion <0;

select * from clientes_morosos

