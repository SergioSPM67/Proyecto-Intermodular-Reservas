
DROP TABLE IF EXISTS RESERVA;
DROP TABLE IF EXISTS DISPONIBLEEN;
DROP TABLE IF EXISTS HORARIO;
DROP TABLE IF EXISTS RECURSO;
DROP TABLE IF EXISTS ADMINISTRADOR;
DROP TABLE IF EXISTS USUARIONORMAL;
DROP TABLE IF EXISTS USUARIO;


CREATE TABLE USUARIO (
    id_usuario INT(3) PRIMARY KEY,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(100) NOT NULL,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    fecha_nacimiento DATE,
    tipo_usuario ENUM('Administrador', 'Normal') NOT NULL
);

CREATE TABLE ADMINISTRADOR (
    id_usuario INT(3) PRIMARY KEY,
    telefono_guardia VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE USUARIONORMAL (
    id_usuario INT(3) PRIMARY KEY,
    direccion VARCHAR(200),
    telefono_movil VARCHAR(20),
    fotografia VARCHAR(255),
    FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE RECURSO (
    id_recurso INT(3) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(100),
    ubicacion VARCHAR(200),
    capacidad INT(3)
);

CREATE TABLE HORARIO (
    id_horario INT(3) PRIMARY KEY,
    dia_semana ENUM('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL
);

CREATE TABLE DISPONIBLEEN (
    id_recurso INT(3),
    id_horario INT(3),
    PRIMARY KEY (id_recurso, id_horario),
    FOREIGN KEY (id_recurso) REFERENCES RECURSO(id_recurso) ON DELETE CASCADE,
    FOREIGN KEY (id_horario) REFERENCES HORARIO(id_horario) ON DELETE CASCADE
);

CREATE TABLE RESERVA (
    id_recurso INT(3),
    id_reserva_local INT(3),
    id_usuario INT(3) NOT NULL,
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    coste DECIMAL(10,2),
    numero_plazas INT(3),
    motivo VARCHAR(20),
    observaciones VARCHAR(20),
    PRIMARY KEY (id_recurso, id_reserva_local),
    FOREIGN KEY (id_recurso) REFERENCES RECURSO(id_recurso) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario) REFERENCES USUARIONORMAL(id_usuario) ON DELETE CASCADE
);


INSERT INTO USUARIO VALUES 
(1, 'sergio.admin@correo.es', 'admin123', 'Sergio Pascual Molina', '1995-01-01', 'Administrador'),
(2, 'user2@mail.com', 'pass', 'Juan Garcia', '1990-05-10', 'Normal'),
(3, 'user3@mail.com', 'pass', 'Ana Lopez', '1998-11-20', 'Normal'),
(4, 'user4@mail.com', 'pass', 'Pedro Ruiz', '1992-03-15', 'Normal'),
(5, 'user5@mail.com', 'pass', 'Marta Sanz', '2000-07-30', 'Normal');

INSERT INTO ADMINISTRADOR VALUES (1, '600000001');

INSERT INTO USUARIONORMAL VALUES 
(2, 'Calle Mayor 1', '611111111', 'foto2.jpg'),
(3, 'Calle Menor 2', '622222222', 'foto3.jpg'),
(4, 'Avenida Real 3', '633333333', 'foto4.jpg'),
(5, 'Plaza España 4', '644444444', 'foto5.jpg');

INSERT INTO RECURSO VALUES 
(1, 'Sala Juntas', 'Sala pequeña', 'Planta 1', 10),
(2, 'Aula Magna', 'Sala conferencias', 'Planta 0', 100),
(3, 'Laboratorio', 'Química', 'Planta 2', 15),
(4, 'Taller 1', 'Mecánica', 'Planta 0', 20),
(5, 'Biblioteca', 'Estudio', 'Planta 0', 50);

INSERT INTO HORARIO VALUES 
(1, 'Lunes', '08:00', '10:00'),
(2, 'Martes', '10:00', '12:00'),
(3, 'Miércoles', '12:00', '14:00'),
(4, 'Jueves', '16:00', '18:00'),
(5, 'Viernes', '18:00', '20:00');

INSERT INTO DISPONIBLEEN VALUES (1,1), (2,2), (3,3), (4,4), (5,5);

INSERT INTO RESERVA VALUES 
(1, 101, 2, '2026-03-10', '08:00', '10:00', 5.00, 2, 'Reunión', 'Ok'),
(2, 102, 3, '2026-03-11', '10:00', '12:00', 0.00, 50, 'Charla', 'Proyector'),
(3, 103, 4, '2026-03-12', '12:00', '14:00', 10.00, 1, 'Práctica', 'Urgente'),
(1, 104, 2, '2026-03-15', '16:00', '18:00', 5.00, 5, 'Reunión 2', 'Prueba'),
(5, 105, 5, '2026-03-16', '18:00', '20:00', 0.00, 10, 'Estudio', 'Silencio');