CREATE TABLE IF NOT EXISTS Personas(
id_persona int not null primary key auto_increment,
nombre varchar(50) not null,
correo varchar(50),
direccion varchar(50) not null,
telefono varchar(50) not null);

CREATE TABLE IF NOT EXISTS Cliente(
id_cliente int not null primary key auto_increment,
id_persona int not null,
foreign key (id_persona) references Persona(id_persona));

-- Tabla Personas le hereda a tabla cliente los valoers de nombre correo y demas para que 
-- posteriormente pedidos se relacione con cliente usando id_cliente para saber quien hizo dicho pedido 

CREATE TABLE if NOT EXISTS Pedidos(
    id_pedidos int not null primary key auto_increment,
    id_cliente int not null,
    fecha_pedido DATE,
    metodo_pago enum(('efectivo', 'tarjeta','app')),
    -- Metodo de pago fue estipulado como varchar pero tiene mayor sentido un enum
    -- debido a que en la actualidad solo existe el pago en efectivo o en tarjeta, pero le adicione el pago por app
    -- como paypal o apple pay
    total DECIMAL(10,2),
    estado enum('pendiente', 'preparacion', 'entregado', 'cancelado'),
    foreign Key (id_cliente) REFERENCES Cliente(id_cliente)
);

-- Tabla pedidos pizza, tabla intermedia para un mejor manejo de la base de datos

CREATE TABLE IF NOT EXISTS Pedidos_Pizza(
    id_pizza int not null primary key auto_increment,
    id_pedido int not null,
    cantidad int not null,
    foreign Key (id_pedidos) REFERENCES Pedidos(id_pedidos)
)

DELIMITER $$
CREATE PROCEDURE fpedidos ()
BEGIN
 SELECT
 pe.nombre,
 ps.id_pedidos,
 ps.total,
 ps.estado

 FROM Pedidos ps
 LEFT JOIN personas on pe.id_persona = 
END $$ 
DELIMITER