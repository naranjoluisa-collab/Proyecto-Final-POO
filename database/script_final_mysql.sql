-- ==========================================================
-- SCRIPT SQL INTEGRAL - PROYECTO E-SPORTS (SENA)
-- VERSION FINAL SINCRONIZADA CON DJANGO MODELS
-- ==========================================================

DROP DATABASE IF EXISTS esports_db;
CREATE DATABASE esports_db CHARACTER SET utf8mb4;
USE esports_db;

-- 1. TABLAS MAESTRAS (CATALOGOS)
CREATE TABLE api_tipodocumento (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(45) NOT NULL);
CREATE TABLE api_tipousuario (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(45) NOT NULL);
CREATE TABLE api_comuna (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(45) NOT NULL UNIQUE);
CREATE TABLE api_tipocontacto (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(45) NOT NULL);
CREATE TABLE api_tipocontrol (id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(45) NOT NULL);

-- 10 PLATAFORMAS (SOLICITADAS)
CREATE TABLE api_plataforma (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL,
    descripcion TEXT
);

INSERT INTO api_plataforma (nombre, descripcion) VALUES 
('PlayStation 5', 'Consola de sobremesa de novena generación de Sony'),
('Xbox Series X', 'Consola de sobremesa de novena generación de Microsoft'),
('Nintendo Switch', 'Consola híbrida de Nintendo'),
('PC Master Race', 'Computador de escritorio de alto rendimiento'),
('PlayStation 4 Pro', 'Consola de sobremesa de octava generación mejorada de Sony'),
('Xbox One S', 'Consola de sobremesa de octava generación de Microsoft'),
('Android Mobile', 'Dispositivos móviles con sistema operativo Android'),
('iOS Mobile', 'Dispositivos móviles con sistema operativo iOS de Apple'),
('Arcade Machine', 'Máquina recreativa de uso público'),
('Steam Deck', 'Consola portátil de Valve para PC gaming');

-- 2. UBICACIÓN
CREATE TABLE api_barrio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL,
    comuna_id INT NOT NULL,
    CONSTRAINT FK_Barrio_Comuna FOREIGN KEY (comuna_id) REFERENCES api_comuna(id)
);

-- 3. JUEGOS Y LOGROS
CREATE TABLE api_juego (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    calificacion_esrb VARCHAR(10),
    estudio_desarrollador VARCHAR(100),
    num_jugadores INT DEFAULT 1,
    tipo_juego VARCHAR(20),
    stock INT DEFAULT 0
);

-- Tabla intermedia para ManyToMany en Juego
CREATE TABLE api_juego_plataformas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    juego_id INT NOT NULL,
    plataforma_id INT NOT NULL,
    CONSTRAINT FK_JP_Juego FOREIGN KEY (juego_id) REFERENCES api_juego(id),
    CONSTRAINT FK_JP_Plataforma FOREIGN KEY (plataforma_id) REFERENCES api_plataforma(id)
);

CREATE TABLE api_trofeo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    puntos INT DEFAULT 0,
    juego_id INT NOT NULL,
    CONSTRAINT FK_Trofeo_Juego FOREIGN KEY (juego_id) REFERENCES api_juego(id)
);

-- 4. USUARIOS (ENTIDAD PRINCIPAL)
CREATE TABLE api_usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo_documento_id INT NOT NULL,
    num_documento VARCHAR(20) NOT NULL UNIQUE,
    nombre_completo VARCHAR(100) NOT NULL,
    edad INT,
    sexo VARCHAR(15),
    barrio_id INT NOT NULL,
    direccion VARCHAR(100),
    nickname VARCHAR(45) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    tipo_usuario_id INT NOT NULL,
    puntos_totales INT DEFAULT 0,
    acudiente_id INT NULL,
    CONSTRAINT FK_Usuario_Doc FOREIGN KEY (tipo_documento_id) REFERENCES api_tipodocumento(id),
    CONSTRAINT FK_Usuario_Tipo FOREIGN KEY (tipo_usuario_id) REFERENCES api_tipousuario(id),
    CONSTRAINT FK_Usuario_Barrio FOREIGN KEY (barrio_id) REFERENCES api_barrio(id),
    CONSTRAINT FK_Usuario_Acudiente FOREIGN KEY (acudiente_id) REFERENCES api_usuario(id)
);

-- 5. TELEFONO USUARIO
CREATE TABLE api_telefonousuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    numero VARCHAR(20) NOT NULL,
    tipo_id INT NOT NULL,
    CONSTRAINT FK_Tel_Usuario FOREIGN KEY (usuario_id) REFERENCES api_usuario(id) ON DELETE CASCADE,
    CONSTRAINT FK_Tel_Tipo FOREIGN KEY (tipo_id) REFERENCES api_tipocontacto(id)
);

-- 6. EQUIPOS Y TABLAS INTERMEDIAS
CREATE TABLE api_equipo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    juego_id INT NOT NULL,
    horas_juego DECIMAL(8,2) DEFAULT 0,
    nivel VARCHAR(20) DEFAULT 'AMATEUR',
    CONSTRAINT FK_Equipo_Juego FOREIGN KEY (juego_id) REFERENCES api_juego(id)
);

-- Intermedia para atletas (ManyToMany con Usuario)
CREATE TABLE api_equipo_atletas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipo_id INT NOT NULL,
    usuario_id INT NOT NULL,
    CONSTRAINT FK_EA_Equipo FOREIGN KEY (equipo_id) REFERENCES api_equipo(id),
    CONSTRAINT FK_EA_Usuario FOREIGN KEY (usuario_id) REFERENCES api_usuario(id)
);

-- Intermedia para trofeos
CREATE TABLE api_equipo_trofeos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipo_id INT NOT NULL,
    trofeo_id INT NOT NULL,
    CONSTRAINT FK_ET_Equipo FOREIGN KEY (equipo_id) REFERENCES api_equipo(id),
    CONSTRAINT FK_ET_Trofeo FOREIGN KEY (trofeo_id) REFERENCES api_trofeo(id)
);

-- 7. SESIONES Y HARDWARE
CREATE TABLE sesion_entrenamiento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    juego_id INT DEFAULT NULL,
    arbitro_id INT DEFAULT NULL,
    fecha_agendamiento DATE NOT NULL,
    hora_inicio TIME DEFAULT NULL,
    hora_fin TIME DEFAULT NULL,
    puntos_experiencia INT DEFAULT 0,
    estado VARCHAR(20) NOT NULL DEFAULT 'AGENDADA',
    CONSTRAINT fk_sesion_juego FOREIGN KEY (juego_id) REFERENCES api_juego(id),
    CONSTRAINT fk_sesion_arbitro FOREIGN KEY (arbitro_id) REFERENCES api_usuario(id)
) ENGINE=InnoDB;

CREATE TABLE api_consola (
    id INT AUTO_INCREMENT PRIMARY KEY,
    num_serie VARCHAR(100) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    direccion_ip VARCHAR(45) DEFAULT NULL,
    mac_utp VARCHAR(17) DEFAULT NULL,
    mac_wifi VARCHAR(17) DEFAULT NULL,
    total_controles INT NOT NULL DEFAULT 0,
    plataforma_id INT NOT NULL,
    CONSTRAINT fk_consola_plataforma FOREIGN KEY (plataforma_id) REFERENCES api_plataforma(id)
) ENGINE=InnoDB;

CREATE TABLE api_control (
    id INT AUTO_INCREMENT PRIMARY KEY,
    num_serie VARCHAR(50) NOT NULL UNIQUE,
    tipo_id INT NOT NULL,
    plataforma_id INT NOT NULL,
    CONSTRAINT FK_Control_Tipo FOREIGN KEY (tipo_id) REFERENCES api_tipocontrol(id),
    CONSTRAINT FK_Control_Plataforma FOREIGN KEY (plataforma_id) REFERENCES api_plataforma(id)
);


-- ==========================================================
-- 8. POBLACIÓN DE DATOS (MÍNIMO 5 REGISTROS POR TABLA)
-- ==========================================================

INSERT INTO api_tipodocumento (nombre) VALUES ('CC'), ('TI'), ('CE'), ('Pasaporte'), ('PEP');
INSERT INTO api_tipousuario (nombre) VALUES ('Atleta'), ('Entrenador'), ('Admin'), ('Proveedor'), ('Socio');
INSERT INTO api_comuna (nombre) VALUES ('Poblado'), ('Laureles'), ('Belén'), ('Aranjuez'), ('Robledo');
INSERT INTO api_barrio (nombre, comuna_id) VALUES ('Manila', 1), ('Lorena', 2), ('Rosales', 3), ('Manrique', 4), ('Aures', 5);
INSERT INTO api_tipocontacto (nombre) VALUES ('Móvil'), ('Fijo'), ('Trabajo'), ('WhatsApp'), ('Emergencia');
INSERT INTO api_tipocontrol (nombre) VALUES ('Mando Inalámbrico'), ('Mando Cable'), ('Joystick Arcade'), ('Volante'), ('Flystick');

-- 5 JUEGOS
INSERT INTO api_juego (nombre, calificacion_esrb, estudio_desarrollador, num_jugadores, tipo_juego, stock) VALUES 
('League of Legends', 'T', 'Riot Games', 10, 'Digital', 100),
('Valorant', 'T', 'Riot Games', 10, 'Digital', 50),
('FIFA 25', 'E', 'EA Sports', 2, 'Físico', 20),
('Counter-Strike 2', 'M', 'Valve', 10, 'Digital', 10),
('Elden Ring', 'M', 'FromSoftware', 1, 'Físico', 15);

-- 5 TROFEOS
INSERT INTO api_trofeo (nombre, descripcion, puntos, juego_id) VALUES 
('Campeón de Invocador', 'Ganar 100 partidas ranked en League of Legends', 500, 1),
('Francotirador Elite', 'Alcanzar rango Diamante en Valorant', 400, 2),
('Goleador Histórico', 'Marcar 1000 goles en FIFA 25', 300, 3),
('Jefe de Mapa', 'Ganar 50 partidas competitivas en Counter-Strike 2', 350, 4),
('Señor del Anillo Ancestral', 'Completar Elden Ring al 100%', 600, 5);

-- USUARIOS
INSERT INTO api_usuario (tipo_documento_id, num_documento, nombre_completo, edad, sexo, barrio_id, direccion, nickname, contrasena, tipo_usuario_id) VALUES 
(1, '1001', 'Juan Perez', 20, 'Masculino', 1, 'Calle 10', 'juan_pro', 'pass1', 1),
(1, '1002', 'Maria Gomez', 22, 'Femenino', 2, 'Calle 20', 'mery_gamer', 'pass2', 1),
(2, '1003', 'Carlos Ruiz', 19, 'Masculino', 3, 'Calle 30', 'charlie_ace', 'pass3', 1),
(1, '1004', 'Ana Lopez', 25, 'Femenino', 4, 'Calle 40', 'ana_win', 'pass4', 2),
(1, '1005', 'Luis Sosa', 30, 'Masculino', 5, 'Calle 50', 'luis_admin', 'pass5', 3);

-- TELEFONOS
INSERT INTO api_telefonousuario (usuario_id, numero, tipo_id) VALUES 
(1, '3001234567', 1), (2, '3109876543', 1), (3, '3205554433', 2), (4, '3151112233', 4), (5, '3016667788', 1);

-- 5 EQUIPOS (nivel como TEXTO, alineado con Django y método calcular_nivel)
INSERT INTO api_equipo (nombre, juego_id, horas_juego, nivel) VALUES 
('Team Alpha', 1, 150.00, 'AVANZADO'), 
('Team Bravo', 2, 80.00, 'AMATEUR'),
('Team Charlie', 3, 45.25, 'AMATEUR'),
('Team Delta', 4, 300.50, 'EXPERTO'),
('Team Echo', 5, 550.00, 'SÚPER EXPERTO');

-- 5 CONSOLAS
INSERT INTO api_consola (num_serie, nombre, stock, direccion_ip, mac_utp, mac_wifi, total_controles, plataforma_id) VALUES
('PS5-001', 'PlayStation 5', 3, '192.168.1.10', 'AA:BB:CC:DD:EE:01', 'AA:BB:CC:DD:EE:11', 4, 1),
('XBX-001', 'Xbox Series X', 2, '192.168.1.11', 'AA:BB:CC:DD:EE:02', 'AA:BB:CC:DD:EE:12', 4, 2),
('SW-001', 'Nintendo Switch', 4, '192.168.1.12', 'AA:BB:CC:DD:EE:03', 'AA:BB:CC:DD:EE:13', 2, 3),
('PC-001', 'PC Gamer 1', 5, '192.168.1.20', 'AA:BB:CC:DD:EE:04', 'AA:BB:CC:DD:EE:14', 1, 4),
('PC-002', 'PC Gamer 2', 5, '192.168.1.21', 'AA:BB:CC:DD:EE:05', 'AA:BB:CC:DD:EE:15', 1, 4);

-- 5 CONTROLES
INSERT INTO api_control (num_serie, tipo_id, plataforma_id) VALUES
('CTR-PS5-01', 1, 1),
('CTR-PS5-02', 1, 1),
('CTR-XBX-01', 1, 2),
('CTR-XBX-02', 2, 2),
('CTR-PC-ARC-01', 3, 4);

-- 5 SESIONES DE ENTRENAMIENTO
INSERT INTO sesion_entrenamiento (juego_id, arbitro_id, fecha_agendamiento, hora_inicio, hora_fin, puntos_experiencia, estado) VALUES 
(1, 4, '2025-01-15', '14:00:00', '16:00:00', 10, 'FINALIZADA'),
(2, 4, '2025-01-16', '10:00:00', '12:00:00', 10, 'FINALIZADA'),
(3, 4, '2025-01-20', '15:00:00', NULL, 0, 'CANCELADA'),
(4, 4, '2025-07-10', '09:00:00', NULL, 0, 'AGENDADA'),
(5, 4, '2025-07-12', '11:00:00', NULL, 0, 'AGENDADA');

-- RELACIONES INTERMEDIAS
INSERT INTO api_juego_plataformas (juego_id, plataforma_id) VALUES (1, 4), (2, 4), (3, 1), (4, 4), (5, 1);
INSERT INTO api_equipo_atletas (equipo_id, usuario_id) VALUES (1, 1), (1, 2), (2, 3), (3, 4), (4, 1);
INSERT INTO api_equipo_trofeos (equipo_id, trofeo_id) VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5);