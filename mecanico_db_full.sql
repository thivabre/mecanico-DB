drop DataBase mecanico;
create DataBase mecanico;
use mecanico;

create table if not exists mecanico(
	id_mecanico  INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	tel_mec int,
	nombre_mec  varchar(40),
	apellido_mec varchar (40),
	dni_mec int
);

create table if not exists horario(
	id_horario INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	hora_entrada TIME,
	hora_salida TIME,
	horas_total varchar(7)
);

create table if not exists proveedor(
	id_proveedor INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	nombre_provee varchar (50) NOT NULL,
	ape_provee varchar(50) NOT NULL,
	dni_provee int NOT NULL,
	tel_provee int NOT NULL,
	direccion_provee varchar(70) NOT NULL
);

create table if not exists repuestos(
	id_repuestos INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	nombre_rep varchar(50) NOT NULL,
	stock_rep int NOT NULL,
	precio_rep int NOT NULL,
	unidad_med_rep varchar(15) NOT NULL
);

create table if not exists cliente(
	id_cliente INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	nombre_cli varchar (20) NOT NULL,
	apellido_cli varchar (20) NOT NULL,
	dni_cli int NOT NULL,
	tel_ci int NOT NULL,
	direccion_cli varchar(70) NOT NULL
);

create table if not exists vehiculo( 
	id_vehiculo INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	patente varchar (6) NOT NULL,
	color varchar(10) NOT NULL,
	marca varchar(20) NOT NULL,
	modelo varchar(20) NOT NULL,
	id_cliente int NOT NULL,
	foreign key (id_cliente) references cliente(id_cliente)
);

create table if not exists diagnosticador(
	id_diagnosticador INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
	rubro varchar (40) NOT NULL,
	id_mecanico int NOT NULL,
	foreign key (id_mecanico) references mecanico(id_mecanico)
);

create table inter_rep_prov(
	id_repuestos int not null,
    id_proveedor int not null,
    primary key(id_repuestos, id_proveedor),
    foreign key (id_repuestos) references repuestos(id_repuestos),
    foreign key (id_proveedor) references proveedor(id_proveedor)
);

create table reparador(
	id_reparador int not null auto_increment primary key,
    id_horario int not null,
    id_mecanico int not null,
    foreign key (id_horario) references horario(id_horario),
    foreign key (id_mecanico) references mecanico(id_mecanico)
);

create table ficha(
	id_ficha int not null auto_increment primary key,
    fecha date not null,
    hora varchar(5),
    id_vehiculo int not null,
    foreign key (id_vehiculo) references vehiculo(id_vehiculo)
);

create table diagnostico(
	id_diagnostico int not null auto_increment primary key,
    nro_fallas int not null,
    info varchar(300) not null,
    id_diagnosticador int not null,
    foreign key (id_diagnosticador) references diagnosticador(id_diagnosticador)
);

create table orden_servicio(
	id_orden int not null auto_increment primary key,
    fecha_sal date,
    fecha_ent date not null,
    estado varchar(10) not null,
    id_ficha int not null unique,
    id_reparador int not null unique,
    foreign key (id_ficha) references ficha(id_ficha),
    foreign key (id_reparador) references reparador(id_reparador)
);

create table presupuesto(
	id_presupuesto int not null auto_increment primary key,
    valor_est int not null,
    fecha_emi date not null,
    id_orden int not null unique,
    id_diagnostico int not null unique,
    foreign key (id_orden) references orden_servicio(id_orden),
    foreign key (id_diagnostico) references diagnostico(id_diagnostico)
);

create table inter_rep_pres(
	id_repuestos int not null,
    id_presupuesto int not null,
    primary key(id_repuestos, id_presupuesto),
    foreign key (id_repuestos) references repuestos(id_repuestos),
    foreign key (id_presupuesto) references presupuesto(id_presupuesto)
);

INSERT INTO mecanico (tel_mec, nombre_mec, apellido_mec, dni_mec) VALUES
(1123456789, 'Carlos',    'Rodríguez',  30456123),
(1134567890, 'Martín',    'González',   28765432),
(1145678901, 'Diego',     'Fernández',  32109876),
(1156789012, 'Sebastián', 'López',      25678901),
(1167890123, 'Pablo',     'Martínez',   31234567),
(1178901234, 'Andrés',    'Sánchez',    27890123),
(1189012345, 'Lucas',     'Pérez',      33456789),
(1190123456, 'Nicolás',   'Ramírez',    29012345),
(1101234567, 'Federico',  'Torres',     34567890),
(1112345678, 'Matías',    'Flores',     26789012);

INSERT INTO horario (hora_entrada, hora_salida, horas_total) VALUES
('07:00:00', '15:00:00', '8hs'),
('08:00:00', '16:00:00', '8hs'),
('09:00:00', '17:00:00', '8hs'),
('10:00:00', '18:00:00', '8hs'),
('11:00:00', '19:00:00', '8hs'),
('12:00:00', '20:00:00', '8hs'),
('07:00:00', '13:00:00', '6hs'),
('13:00:00', '19:00:00', '6hs'),
('07:00:00', '11:00:00', '4hs'),
('15:00:00', '19:00:00', '4hs');

INSERT INTO proveedor (nombre_provee, ape_provee, dni_provee, tel_provee, direccion_provee) VALUES
('AutoParts',    'S.A.',       20111111,  1145001122, 'Av. Corrientes 1234, CABA'),
('RepuStock',    'S.R.L.',     20222222,  1155002233, 'Av. San Martín 500, La Plata'),
('MotoRepuesto', 'S.A.',       20333333,  1165003344, 'Calle Falsa 742, Rosario'),
('AutoCenter',   'S.A.',       20444444,  1175004455, 'Belgrano 321, Córdoba'),
('PiezasYa',     'S.R.L.',     20555555,  1185005566, 'Rivadavia 888, Mendoza'),
('TurboRep',     'S.A.',       20666666,  1195006677, 'Mitre 456, Mar del Plata'),
('FrenazoParts', 'S.R.L.',     20777777,  1101007788, 'Lavalle 99, San Juan'),
('ElectroAuto',  'S.A.',       20888888,  1111008899, 'Tucumán 200, Salta'),
('AceiteMax',    'S.R.L.',     20999999,  1121009900, 'Moreno 333, Bahía Blanca'),
('FilterPro',    'S.A.',       20100000,  1131100011, 'Sarmiento 77, Santa Fe');

INSERT INTO repuestos (nombre_rep, stock_rep, precio_rep, unidad_med_rep) VALUES
('Filtro de aceite',      50, 2500,  'unidad'),
('Pastilla de freno',    100, 4800,  'juego'),
('Correa de distribución', 30, 8500, 'unidad'),
('Bujía',                200, 1200,  'unidad'),
('Amortiguador',          40, 15000, 'unidad'),
('Filtro de aire',        60, 1800,  'unidad'),
('Batería 12V',           20, 22000, 'unidad'),
('Aceite 5W-30',         150, 900,   'litro'),
('Radiador',              15, 18000, 'unidad'),
('Bomba de agua',         25, 9500,  'unidad');

INSERT INTO cliente (nombre_cli, apellido_cli, dni_cli, tel_ci, direccion_cli) VALUES
('Juan',     'García',    34111222, 1123111001, 'Av. Libertad 101, CABA'),
('María',    'Herrera',   28333444, 1134222002, 'Pueyrredón 250, CABA'),
('Roberto',  'Díaz',      31555666, 1145333003, 'Scalabrini Ortiz 75, CABA'),
('Laura',    'Moreno',    29777888, 1156444004, 'Thames 400, CABA'),
('Gustavo',  'Ruiz',      33999000, 1167555005, 'Corrientes 800, Rosario'),
('Claudia',  'Vargas',    27222333, 1178666006, 'Colón 120, Córdoba'),
('Jorge',    'Romero',    35444555, 1189777007, 'San Lorenzo 55, Mendoza'),
('Valeria',  'Castro',    26666777, 1190888008, 'Mitre 300, La Plata'),
('Hernán',   'Ortega',    32888999, 1101999009, 'Belgrano 90, Mar del Plata'),
('Patricia', 'Navarro',   30000111, 1112000010, 'Rivadavia 500, Santa Fe');

INSERT INTO vehiculo (patente, color, marca, modelo, id_cliente) VALUES
('AB123C', 'Rojo',     'Volkswagen', 'Gol',       1),
('CD456E', 'Blanco',   'Ford',       'Focus',      2),
('EF789G', 'Negro',    'Chevrolet',  'Cruze',      3),
('GH012I', 'Plateado', 'Toyota',     'Corolla',    4),
('IJ345K', 'Azul',     'Renault',    'Logan',      5),
('KL678M', 'Gris',     'Peugeot',    '208',        6),
('MN901O', 'Rojo',     'Honda',      'Civic',      7),
('OP234Q', 'Verde',    'Fiat',       'Argo',       8),
('QR567S', 'Blanco',   'Nissan',     'Versa',      9),
('ST890U', 'Negro',    'Hyundai',    'Accent',    10);

INSERT INTO diagnosticador (rubro, id_mecanico) VALUES
('Motor y transmisión',    1),
('Frenos y suspensión',    2),
('Electricidad',           3),
('Dirección',              4),
('Refrigeración',          5),
('Chapa y pintura',        6),
('Aire acondicionado',     7),
('Escape y catalizador',   8),
('Encendido y arranque',   9),
('Neumáticos y alineación',10);

INSERT INTO inter_rep_prov (id_repuestos, id_proveedor) VALUES
(1,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(6,  6),
(7,  7),
(8,  8),
(9,  9),
(10, 10);

INSERT INTO reparador (id_horario, id_mecanico) VALUES
(1,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(6,  6),
(7,  7),
(8,  8),
(9,  9),
(10, 10);

INSERT INTO ficha (fecha, hora, id_vehiculo) VALUES
('2024-01-10', '08:30',  1),
('2024-02-15', '09:00',  2),
('2024-03-20', '10:15',  3),
('2024-04-05', '11:00',  4),
('2024-05-12', '13:30',  5),
('2024-06-18', '14:00',  6),
('2024-07-22', '08:00',  7),
('2024-08-30', '09:45',  8),
('2024-09-14', '15:00',  9),
('2024-10-01', '16:30', 10);

INSERT INTO diagnostico (nro_fallas, info, id_diagnosticador) VALUES
(2, 'Pérdida de aceite en el cárter y desgaste en la correa de distribución.',           1),
(1, 'Pastillas de freno traseras desgastadas al límite, requieren reemplazo inmediato.',  2),
(3, 'Falla en el alternador, batería descargada y corto en el tablero.',                 3),
(1, 'Juego excesivo en la dirección, cremallera con desgaste.',                          4),
(2, 'Pérdida en el sistema de refrigeración y termostato defectuoso.',                   5),
(1, 'Oxidación en panel trasero derecho y deformación leve en paragolpes.',              6),
(2, 'Gas de A/C bajo y compresor con ruido anormal en marcha.',                          7),
(1, 'Catalizador obstruido, genera aumento en el consumo de combustible.',               8),
(2, 'Motor de arranque con desgaste en la corona y bobina de encendido fallando.',       9),
(1, 'Neumático trasero derecho con desgaste irregular, requiere balanceo y alineación.', 10);

-- =============================================
-- TABLAS DEPENDIENTES DE SEGUNDO NIVEL
-- =============================================

-- Nota: id_ficha e id_reparador son UNIQUE en orden_servicio
INSERT INTO orden_servicio (fecha_sal, fecha_ent, estado, id_ficha, id_reparador) VALUES
('2024-01-15', '2024-01-10', 'Cerrada',    1,  1),
('2024-02-20', '2024-02-15', 'Cerrada',    2,  2),
('2024-03-25', '2024-03-20', 'Cerrada',    3,  3),
(NULL,         '2024-04-05', 'En proceso', 4,  4),
(NULL,         '2024-05-12', 'En proceso', 5,  5),
('2024-06-22', '2024-06-18', 'Cerrada',    6,  6),
(NULL,         '2024-07-22', 'Pendiente',  7,  7),
('2024-09-05', '2024-08-30', 'Cerrada',    8,  8),
(NULL,         '2024-09-14', 'En proceso', 9,  9),
(NULL,         '2024-10-01', 'Pendiente', 10, 10);

-- Nota: id_orden e id_diagnostico son UNIQUE en presupuesto
INSERT INTO presupuesto (valor_est, fecha_emi, id_orden, id_diagnostico) VALUES
(25000,  '2024-01-11',  1,  1),
(12000,  '2024-02-16',  2,  2),
(38000,  '2024-03-21',  3,  3),
(15000,  '2024-04-06',  4,  4),
(22000,  '2024-05-13',  5,  5),
(8000,   '2024-06-19',  6,  6),
(30000,  '2024-07-23',  7,  7),
(18000,  '2024-08-31',  8,  8),
(27000,  '2024-09-15',  9,  9),
(11000,  '2024-10-02', 10, 10);

INSERT INTO inter_rep_pres (id_repuestos, id_presupuesto) VALUES
(1,  1),
(2,  1),
(3,  1),
(4,  1),
(2,  2),
(3,  3),
(4,  4),
(5,  5),
(6,  6),
(7,  7),
(8,  8),
(9,  9),
(10, 10);

select c.nombre_cli, c.apellido_cli, c.dni_cli, v.patente, v.marca, v.modelo, f.fecha, f.hora, p.valor_est
from cliente as c 
join vehiculo as v on c.id_cliente = v.id_cliente
join ficha as f on v.id_vehiculo = f.id_vehiculo
join orden_servicio as os on f.id_ficha = os.id_ficha
join presupuesto as p on os.id_orden = p.id_orden
where c.id_cliente=1;

select SUM(r.precio_rep) as precio_total
from cliente as c 
join vehiculo as v on c.id_cliente = v.id_cliente
join ficha as f on v.id_vehiculo = f.id_vehiculo
join orden_servicio as os on f.id_ficha = os.id_ficha
join presupuesto as p on os.id_orden = p.id_orden
join inter_rep_pres as irp on p.id_presupuesto = irp.id_presupuesto
join repuestos as r on irp.id_repuestos = r.id_repuestos
where c.id_cliente=1;

select r.nombre_rep, r.precio_rep
from presupuesto as p 
join inter_rep_pres as irp on p.id_presupuesto = irp.id_presupuesto
join repuestos as r on irp.id_repuestos = r.id_repuestos
where p.id_presupuesto = 1