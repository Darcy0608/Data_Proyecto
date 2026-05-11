-- VAMOS HACER LAS CONSULTAS SIMPLES
-- VER TODAS LAS MASCOTAS
SELECT * FROM Mascotas;

-- VER MASCOTAS DISPONIBLES CON SU RAZA Y TAMAÑO
SELECT Nombre, Raza, Tamaño 
FROM Mascotas 
WHERE Estado_adopcion = "Disponible";

-- VER DENUNCIAS QUE SIGUEN ABIERTAS
SELECT * FROM Denuncias WHERE Estado_denuncia = "Abierta";


-- CONSULTAS CON JOIN
-- VER NOMBRE Y CORREO DE LOS USUARIOS
SELECT UsuariosCivil.Nombre_uno, Usuarios.Correo 
FROM Usuarios
JOIN UsuariosCivil ON Usuarios.Id_usuario = UsuariosCivil.Id_usuario;

-- VER LOS DATOS DE LAS FUNDACIONES Y EL USUARIO QUE LAS MANEJA
SELECT Usuarios.Correo, Fundaciones.Nombre_Organizacion, Fundaciones.Estado_verificacion
FROM Usuarios 
JOIN Fundaciones ON Fundaciones.Id_usuario = Usuarios.Id_usuario;


-- CONSULTAS DE ACTIVIDAD
-- VER QUE MASCOTA TIENE CADA FUNDACION
SELECT Fundaciones.Nombre_Organizacion, Mascotas.Nombre 
FROM Fundaciones 
JOIN Mascotas ON Fundaciones.Id_fundacion = Mascotas.Id_fundacion;

-- VER QUIEN PUSO UNA DENUNCIA Y QUE REPORTO
SELECT UsuariosCivil.Nombre_uno, Denuncias.Descripcion_hecho 
FROM Usuarios 
JOIN Denuncias ON Denuncias.Id_usuario = Usuarios.Id_usuario
JOIN UsuariosCivil ON Usuarios.Id_usuario = UsuariosCivil.Id_usuario;

-- VER EL ESTADO DE LAS SOLICITUDES DE ADOPCION (UNE 3 TABLAS)
SELECT UsuariosCivil.Nombre_uno, Mascotas.Nombre, Solicitudes_Adopcion.Estado_solicitud
FROM Solicitudes_Adopcion
JOIN UsuariosCivil ON Solicitudes_Adopcion.Id_usuarioCivil = UsuariosCivil.Id_usuarioCivil
JOIN Mascotas ON Solicitudes_Adopcion.Id_mascota = Mascotas.Id_mascota;