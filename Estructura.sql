-- CREAMOS LA LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS SelloGuardian;
USE SelloGuardian;


-- TABLA ROLES, INDEPENDIENTE
CREATE TABLE IF NOT EXISTS Roles(
Id_rol INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nombre_rol VARCHAR (50) NOT NULL
);


-- CREAMOS LAS TABLAS DEPENDIENTES
-- Tabla Usuarios, dependiente de roles
-- DEFINE QUIEN INICIA SESION
CREATE TABLE IF NOT EXISTS Usuarios(
Id_usuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Correo VARCHAR(70) UNIQUE NOT NULL,
Contraseña VARCHAR(255) NOT NULL,
Telefono VARCHAR (20) NULL,
Fecha_registro DATE NULL,
Id_rol INT NOT NULL,

CONSTRAINT fk_usuario_rol FOREIGN KEY (Id_rol) REFERENCES Roles (Id_rol) ON DELETE RESTRICT
);


-- Tabla Administradores, Dependiente de Usuarios
CREATE TABLE IF NOT EXISTS Administradores(
Id_administrador INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nombre_uno VARCHAR (40) NOT NULL,
Nombre_dos VARCHAR (40) NULL,
Apellido_uno VARCHAR (40) NOT NULL,
Apellido_dos VARCHAR (40)NULL,
Nivel_acceso VARCHAR(20),
Id_usuario INT NOT NULL UNIQUE,

CONSTRAINT fk_administrador_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);


-- Tabla Fundaciones, Dependiente de Usuarios
CREATE TABLE IF NOT EXISTS Fundaciones(
Id_fundacion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Logo VARCHAR (255) NULL,
Nombre_Organizacion VARCHAR (100) NOT NULL,
Descripcion TEXT NOT NULL,
Telefono VARCHAR (20) NOT NULL,
Redes_sociales VARCHAR (255),
Estado_verificacion ENUM('Pendiente', 'Aprobada', 'Rechazada')DEFAULT 'Pendiente',
Documentos_verificacion VARCHAR (255),
Id_usuario INT NOT NULL UNIQUE,

CONSTRAINT fk_fundacion_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);


-- Tabla UsuariosCivil, Depende de Usuarios
-- DEFINE LA INFORMACION DE EL USUARIO
CREATE TABLE IF NOT EXISTS UsuariosCivil(
Id_usuarioCivil INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nombre_uno VARCHAR (50) NOT NULL,
Nombre_dos VARCHAR (50) NULL,
Apellido_uno VARCHAR (50) NOT NULL,
Apellido_dos VARCHAR (50) NULL,
Documento_identidad VARCHAR (60) UNIQUE,
Tipo_vivienda VARCHAR (60),
Tiene_mascotas BOOLEAN,
Ocupacion VARCHAR (60),
Tiempolibre VARCHAR (50),
Id_usuario INT NOT NULL UNIQUE,

CONSTRAINT fk_usuarioCivil_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);


-- Tabla Denuncias, Depende de Usuarios
CREATE TABLE IF NOT EXISTS Denuncias(
Id_denuncia INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Descripcion_hecho TEXT NOT NULL,
Ubicacion VARCHAR(255) NOT NULL,
Fecha_denuncia DATETIME DEFAULT CURRENT_TIMESTAMP,
Evidencia_url VARCHAR(255),
Estado_denuncia ENUM('Abierta', 'Cerrada', 'En proceso') DEFAULT 'Abierta',
Id_usuario INT NOT NULL,
    
CONSTRAINT fk_denuncia_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);


-- Tabla Mascotas, Depende de las fundaciones
CREATE TABLE IF NOT EXISTS Mascotas(
Id_mascota INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nombre VARCHAR(50) NOT NULL,
Raza VARCHAR(50),
Edad_estimada VARCHAR(30),
Tamaño VARCHAR(20), 
Estado_salud TEXT,
Descripcion_personalidad TEXT,
Foto_url VARCHAR(255),
Estado_adopcion ENUM ('Disponible', 'En proceso', 'Adoptado') DEFAULT 'Disponible',
Id_fundacion INT NOT NULL,

CONSTRAINT fk_mascota_fundacion FOREIGN KEY (Id_fundacion) REFERENCES Fundaciones (Id_fundacion) ON DELETE CASCADE
);


-- Tabla Solicitudes_Adopcion, Depende de UsuariosCivil, Mascotas y Fundacion
CREATE TABLE IF NOT EXISTS Solicitudes_Adopcion(
Id_solicitud INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Fecha_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
Mensaje_presentacion TEXT,
Estado_solicitud ENUM ('Pendiente', 'Aprobada', 'Rechazada') DEFAULT 'Pendiente',
Comentarios_fundacion TEXT,
Id_usuarioCivil INT NOT NULL,
Id_mascota INT NOT NULL,
Id_fundacion INT NOT NULL,

CONSTRAINT fk_solicitud_usuariocivil FOREIGN KEY (Id_usuarioCivil) REFERENCES UsuariosCivil (Id_usuarioCivil) ON DELETE CASCADE,
CONSTRAINT fk_solicitud_mascota FOREIGN KEY (Id_mascota) REFERENCES Mascotas (Id_mascota) ON DELETE CASCADE,
CONSTRAINT fk_solicitud_fundacion FOREIGN KEY (Id_fundacion) REFERENCES Fundaciones (Id_fundacion) ON DELETE CASCADE
);