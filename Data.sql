-- VAMOS A INSERTAR LA DATA
USE SelloGuardian;


-- Insertamos los roles
INSERT INTO Roles (Id_rol, Nombre_rol) VALUES
(NULL, "Usuario"),
(NULL, "Administrador"),
(NULL, "Fundacion");
-- SELECT * FROM Roles;


-- INSERTAMOS registros en USUARIOS
INSERT INTO Usuarios (Id_usuario, Correo, Contraseña, Fecha_registro, Id_rol) VALUES  
(NULL,"luis@gmail.com","user5","2024-01-10",1),
(NULL,"huellitas@gmail.com","fund123","2024-01-02",3),
(NULL,"arca@gmail.com","fund456","2024-01-03",3),
(NULL,"vida@gmail.com","fund789","2024-01-04",3),
(NULL,"peluditos@gmail.com","fund101","2024-01-05",3),
(NULL,"juan@gmail.com","user1","2024-01-06",1),
(NULL,"maria@gmail.com","user2","2024-01-07",1),
(NULL,"pedro@gmail.com","user3","2024-01-08",1),
(NULL,"ana@gmail.com","user4","2024-01-09",1),
(NULL,"david@gmail.com","pass123","2024-01-01",2),
(NULL,"elena@gmail.com","user6","2024-01-11",1),
(NULL,"darcy07@gmail.com","pass245","2024-01-01",2),
(NULL,"marlon5@gmail.com","pass248","2024-01-01",2),
(NULL,"diego@gmail.com","user7","2024-01-12",1),
(NULL,"sofia@gmail.com","user8","2024-01-13",1),
(NULL,"mayerli98@gmail.com","pass548","2024-01-01",2),
(NULL,"andres@gmail.com","pass254","2024-01-01",2),
(NULL,"javier@gmail.com","user9","2024-01-14",1),
(NULL,"lucia@gmail.com","user10","2024-01-15",1),
(NULL,"ricardo@gmail.com","user11","2024-01-16",1),
(NULL,"camila@gmail.com","user12","2024-01-17",1),
(NULL,"andres2@gmail.com","user13","2024-01-18",1),
(NULL,"paola@gmail.com","user14","2024-01-19",1),
(NULL,"enmanuel9@gmail.com","pass2594","2024-01-01",2),
(NULL,"vidaAnimal@gmail.com","5561","2024-01-20",3),
(NULL,"sofi23@gmail.com","12453","2024-01-21",1),
(NULL,"lana3@gmail.com","52161","2024-01-22",1),
(NULL,"migue94@gmail.com","5115","2024-01-23",1),
(NULL,"amanda5@gmail.com","0215","2024-01-24",1),
(NULL,"yesi06@gmail.com","50001","2024-01-25",1);
-- SELECT * FROM Usuarios;


-- INSERTAMOS LOS PERFILES ESPECÍFICOS
INSERT INTO Administradores (Id_administrador, Nombre_uno, Nombre_dos, Apellido_uno, Apellido_dos, Nivel_acceso, Id_usuario) VALUES 
(NULL, "David", "Santiago", "Guerrero", "", "SuperAdmin", 10),
(NULL, "Darcy", "Liceth", "Cifuentes", "", "SuperAdmin", 12),
(NULL, "Marlon", "", "Quinayas", "", "SuperAdmin", 13),
(NULL, "Mayerli", "Lorena", "Maca", "Sanchez", "SuperAdmin", 16),
(NULL, "Andres", "", "Vargas", "", "SuperAdmin", 17),
(NULL, "Enmanuel", "Steven", "Hernandez", "Pupiales", "SuperAdmin", 24);
-- SELECT * FROM Administradores;


INSERT INTO Fundaciones (Id_fundacion, Logo, Nombre_Organizacion, Descripcion, Telefono, Redes_sociales, Estado_verificacion, Documentos_verificacion, Id_usuario) VALUES
(NULL, "logo_huellitas.png", "Huellitas Popayán", "Fundación dedicada al rescate y adopción de animales en situación de calle", "3001234567", "@huellitas_popayan", "Aprobada", "doc_huellitas.pdf", 2),
(NULL, "logo_arca.png", "Arca del Cauca", "Organización enfocada en la protección y bienestar animal", "3012345678", "@arca_cauca", "Aprobada", "doc_arca.pdf", 3),
(NULL, "logo_vida.png", "Vida Animal", "Centro de rehabilitación y cuidado para animales vulnerables", "3023456789", "@vida_animal", "Pendiente", "doc_vida.pdf", 4),
(NULL, "logo_peluditos.png", "Peluditos con Amor", "Fundación que promueve la adopción responsable de mascotas", "3034567890", "@peluditos_amor", "Aprobada", "doc_peluditos.pdf", 5),
(NULL, "logo_vida2.png", "Vida Animal Plus", "Nueva sede dedicada al rescate y protección animal", "3045678901", "@vida_animal_plus", "Pendiente", "doc_vida2.pdf", 25);
-- SELECT * FROM Fundaciones;


INSERT INTO UsuariosCivil (Id_usuarioCivil, Nombre_uno, Nombre_dos, Apellido_uno, Apellido_dos, Documento_identidad, Tipo_vivienda, Tiene_mascotas, Ocupacion, Tiempolibre, Id_usuario) VALUES
(NULL, "Luis", "", "Diaz", "", "111", "Casa", 1, "Ingeniero", "Deporte", 1),
(NULL, "Juan", "", "Perez", "", "222", "Casa", 1, "Ingeniero", "Leer", 6),
(NULL, "Maria", "", "Lopez", "", "333", "Apartamento", 0, "Enfermera", "Música", 7),
(NULL, "Juan", "Pedro", "Chamizo", "Gonzales", "444", "Casa", 1, "Estudiante", "Videojuegos", 8),
(NULL, "Ana", "Maria", "Ruiz", "Martinez", "555", "Casa", 1, "Docente", "Leer", 9),
(NULL, "Elena", "Maria", "Gomez", "", "666", "Casa", 0, "Docente", "Cocinar", 11),
(NULL, "Diego", "", "Torres", "Noriega", "777", "Casa", 1, "Ingeniero", "Fútbol", 14),
(NULL, "Sofia", "", "Mora", "", "888", "Apartamento", 1, "Diseñadora", "Arte", 15),
(NULL, "Javier", "", "Rios", "Rios", "999", "Casa", 0, "Conductor", "Descanso", 18),
(NULL, "Lucia", "Fernanda", "Fernandez", "Gomez", "000", "Casa", 1, "Estudiante", "Música", 19),
(NULL, "Ricardo", "", "Paz", "Muñoz", "121", "Casa", 1, "Vendedor", "Televisión", 20),
(NULL, "Camila", "", "Ortega", "", "232", "Apartamento", 0, "Analista", "Series", 21),
(NULL, "Andres", "", "Prado", "", "343", "Casa", 1, "Programador", "Videojuegos", 22),
(NULL, "Paola", "", "Sanchez", "", "454", "Casa", 0, "Secretaria", "Leer", 23),
(NULL, "Sofia", "Alejandra", "Ramos", "", "565", "Apartamento", 1, "Estudiante", "Baile", 26);
-- SELECT * FROM UsuariosCivil;


INSERT INTO Denuncias (Id_denuncia, Descripcion_hecho, Ubicacion, Evidencia_url, Estado_denuncia, Id_usuario) VALUES 
(NULL, "Perro en estado de abandono en el parque", "Barrio Centro", "evidencia1.jpg", "Abierta", 6),
(NULL, "Maltrato animal en una vivienda", "Barrio Norte", "evidencia2.jpg", "Abierta", 7),
(NULL, "Gato atrapado en un árbol hace dos días", "Calle 5", "evidencia3.jpg", "En proceso", 8),
(NULL, "Perrito herido por atropellamiento", "Avenida Panamericana", "evidencia4.jpg", "Abierta", 9),
(NULL, "Venta ilegal de aves silvestres", "Plaza de mercado", "evidencia5.jpg", "Cerrada", 1),
(NULL, "Perro encadenado sin comida", "Barrio Sur", "evidencia6.jpg", "Abierta", 11),
(NULL, "Gato abandonado en una caja", "Parque Principal", "evidencia7.jpg", "En proceso", 14),
(NULL, "Animal enfermo en vía pública", "Calle 10", "evidencia8.jpg", "Abierta", 15),
(NULL, "Maltrato a caballo de carga", "Zona rural", "evidencia9.jpg", "Cerrada", 18),
(NULL, "Perro agresivo sin control", "Barrio San José", "evidencia10.jpg", "Abierta", 19),
(NULL, "Abandono de camada de cachorros", "Barrio Bolívar", "evidencia11.jpg", "En proceso", 20),
(NULL, "Gato herido sin atención", "Calle 8", "evidencia12.jpg", "Abierta", 21),
(NULL, "Venta ilegal de mascotas", "Centro comercial", "evidencia13.jpg", "Cerrada", 22),
(NULL, "Perro en mal estado físico", "Barrio La Esmeralda", "evidencia14.jpg", "Abierta", 23),
(NULL, "Animal atropellado sin ayuda", "Avenida Principal", "evidencia15.jpg", "Abierta", 26);
-- SELECT * FROM Denuncias;


INSERT INTO Mascotas (Id_mascota, Nombre, Raza, Edad_estimada, Tamaño, Estado_salud, Descripcion_personalidad, Foto_url, Estado_adopcion, Id_fundacion) VALUES
(NULL, "Firulais", "Criollo", "2 años", "Mediano", "Saludable", "Juguetón y amigable", "foto1.jpg", "Disponible", 1),
(NULL, "Luna", "Labrador", "5 meses", "Grande", "Saludable", "Muy cariñosa", "foto2.jpg", "Disponible", 2),
(NULL, "Rocky", "Pitbull", "3 años", "Grande", "Recuperado", "Protector", "foto3.jpg", "Adoptado", 3),
(NULL, "Bella", "Poodle", "1 año", "Pequeño", "Saludable", "Tranquila", "foto4.jpg", "Disponible", 4),
(NULL, "Toby", "Golden Retriever", "4 años", "Grande", "Saludable", "Activo y amigable", "foto5.jpg", "Disponible", 5),
(NULL, "Apolo", "Pastor Alemán", "2 años", "Grande", "Saludable", "Obediente", "foto6.jpg", "Disponible", 2),
(NULL, "Nala", "Gato Persa", "3 años", "Pequeño", "Saludable", "Cariñosa", "foto7.jpg", "Disponible", 3),
(NULL, "Max", "Criollo", "1 año", "Mediano", "En tratamiento", "Juguetón", "foto8.jpg", "Disponible", 2),
(NULL, "Simba", "Gato Criollo", "2 años", "Pequeño", "Saludable", "Independiente", "foto9.jpg", "Disponible", 1),
(NULL, "Zeus", "Doberman", "5 años", "Grande", "Saludable", "Protector", "foto10.jpg", "Adoptado", 5),
(NULL, "Milo", "Beagle", "3 años", "Mediano", "Saludable", "Curioso", "foto11.jpg", "Disponible", 2),
(NULL, "Lola", "Criolla", "6 meses", "Pequeño", "Saludable", "Tierna", "foto12.jpg", "Disponible", 3),
(NULL, "Thor", "Bulldog", "4 años", "Mediano", "Problemas respiratorios", "Dormilón", "foto13.jpg", "En proceso", 4),
(NULL, "Kiara", "Gato Siamés", "2 años", "Pequeño", "Saludable", "Juguetona", "foto14.jpg", "Disponible", 1),
(NULL, "Bruno", "Rottweiler", "3 años", "Grande", "Saludable", "Fuerte y leal", "foto15.jpg", "Disponible", 2);
-- SELECT * FROM Mascotas;


INSERT INTO Solicitudes_Adopcion (Id_solicitud, Mensaje_presentacion, Estado_solicitud, Comentarios_fundacion, Id_usuarioCivil, Id_mascota, Id_fundacion) VALUES
(NULL, "Tengo espacio y mucho amor para esta mascota", "Pendiente", "", 1, 1, 5),
(NULL, "Vivo en una casa amplia con patio", "Aprobada", "Buen perfil", 2, 2, 4),
(NULL, "Me gustan los animales desde niño", "Pendiente", "", 3, 3, 4),
(NULL, "Tengo experiencia con mascotas", "Rechazada", "No cumple requisitos", 4, 4, 3),
(NULL, "Quiero adoptar para compañía", "Pendiente", "", 5, 5, 5),
(NULL, "Tengo tiempo libre para cuidarlo", "Aprobada", "Apto", 6, 6, 1),
(NULL, "Vivo solo y quiero compañía", "Pendiente", "", 7, 7, 2),
(NULL, "Tengo otros animales en casa", "Pendiente", "En revisión", 8, 8, 3),
(NULL, "Me encantan los gatos", "Pendiente", "", 9, 9, 1),
(NULL, "Busco mascota para mi familia", "Aprobada", "Familia apta", 10, 10, 5),
(NULL, "Tengo finca con espacio amplio", "Pendiente", "", 11, 11, 3),
(NULL, "Me gustan los perros grandes", "Rechazada", "No tiene espacio", 12, 12, 2),
(NULL, "Quiero adoptar responsablemente", "Pendiente", "Validando datos", 13, 13, 3),
(NULL, "Tengo experiencia en cuidado animal", "Pendiente", "", 14, 14, 4),
(NULL, "Busco compañero de vida", "Aprobada", "Apto", 15, 15, 5);
-- SELECT * FROM Solicitudes_Adopcion;