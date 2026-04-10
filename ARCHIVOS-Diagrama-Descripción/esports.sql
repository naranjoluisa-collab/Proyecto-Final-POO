-- ==========================================================
-- 1. CREACIÓN DE LA BASE DE DATOS
-- ==========================================================
USE master;
GO

IF DB_ID('esports_db') IS NOT NULL
    DROP DATABASE esports_db;
GO

CREATE DATABASE esports_db;
GO

USE esports_db;
GO

-- ==========================================================
-- 2. TABLAS MAESTRAS (Sin dependencias)
-- ==========================================================
CREATE TABLE api_tipodocumento (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(45) NOT NULL
);

CREATE TABLE api_tipousuario (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(45) NOT NULL
);

CREATE TABLE api_comuna (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(45) NOT NULL UNIQUE
);

CREATE TABLE api_plataforma (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(45) NOT NULL,
    marca NVARCHAR(45) NOT NULL
);

-- ==========================================================
-- 3. TABLAS CON DEPENDENCIAS SIMPLES
-- ==========================================================
CREATE TABLE api_barrio (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(45) NOT NULL,
    comuna_id INT NOT NULL,
    CONSTRAINT FK_Barrio_Comuna FOREIGN KEY (comuna_id) REFERENCES api_comuna(id)
);

CREATE TABLE api_juego (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(100) NOT NULL,
    calificacion_esrb NVARCHAR(10),
    estudio_desarrollador NVARCHAR(100),
    num_jugadores INT DEFAULT 1,
    tipo_juego NVARCHAR(20), -- Físico o Digital
    stock INT DEFAULT 0
);

-- ==========================================================
-- 4. ENTIDAD PRINCIPAL: USUARIO
-- ========================== ================================
CREATE TABLE api_usuario (
    id INT IDENTITY(1,1) PRIMARY KEY,
    tipo_documento_id INT NOT NULL,
    num_documento NVARCHAR(20) NOT NULL UNIQUE,
    nombre_completo NVARCHAR(100) NOT NULL,
    edad INT,
    sexo NVARCHAR(15),
    barrio_id INT NOT NULL,
    direccion NVARCHAR(100),
    nickname NVARCHAR(45) NOT NULL UNIQUE,
    contrasena NVARCHAR(255) NOT NULL,
    tipo_usuario_id INT NOT NULL,
    puntos_totales INT DEFAULT 0,
    acudiente_id INT NULL,
    CONSTRAINT FK_Usuario_Doc FOREIGN KEY (tipo_documento_id) REFERENCES api_tipodocumento(id),
    CONSTRAINT FK_Usuario_Tipo FOREIGN KEY (tipo_usuario_id) REFERENCES api_tipousuario(id),
    CONSTRAINT FK_Usuario_Barrio FOREIGN KEY (barrio_id) REFERENCES api_barrio(id),
    CONSTRAINT FK_Usuario_Acudiente FOREIGN KEY (acudiente_id) REFERENCES api_usuario(id)
);

-- ==========================================================
-- 5. RELACIONES MUCHOS A MUCHOS Y TRANSACCIONALES
-- ==========================================================
CREATE TABLE api_juego_plataformas (
    id INT IDENTITY(1,1) PRIMARY KEY,
    juego_id INT NOT NULL,
    plataforma_id INT NOT NULL,
    CONSTRAINT FK_JP_Juego FOREIGN KEY (juego_id) REFERENCES api_juego(id),
    CONSTRAINT FK_JP_Plataforma FOREIGN KEY (plataforma_id) REFERENCES api_plataforma(id)
);

CREATE TABLE api_equipo (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre NVARCHAR(100) NOT NULL,
    juego_id INT NOT NULL,
    horas_juego DECIMAL(8,2) DEFAULT 0,
    nivel INT DEFAULT 1,
    CONSTRAINT FK_Equipo_Juego FOREIGN KEY (juego_id) REFERENCES api_juego(id)
);

-- ==========================================================
-- 6. DATOS DE PRUEBA (Mínimo 5 por entidad principal)
-- ==========================================================
INSERT INTO api_tipodocumento (nombre) VALUES ('Cédula'), ('Tarjeta Identidad');
INSERT INTO api_tipousuario (nombre) VALUES ('Atleta'), ('Entrenador'), ('Administrador');
INSERT INTO api_comuna (nombre) VALUES ('Poblado'), ('Laureles'), ('Belén');
INSERT INTO api_barrio (nombre, comuna_id) VALUES ('Manila', 1), ('Lorena', 2), ('Rosales', 3);
INSERT INTO api_plataforma (nombre, marca) VALUES ('PS5', 'Sony'), ('PC', 'Custom');
INSERT INTO api_juego (nombre, tipo_juego, stock) VALUES ('League of Legends', 'Digital', 10), ('FIFA 25', 'Físico', 5);

-- Inserción de un usuario de prueba
INSERT INTO api_usuario (tipo_documento_id, num_documento, nombre_completo, barrio_id, nickname, contrasena, tipo_usuario_id)
VALUES (1, '1001', 'Juan Perez', 1, 'juan_pro', 'hash123', 1);