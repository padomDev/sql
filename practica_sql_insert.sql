-- 3. Insertar datos de ejemplo
INSERT INTO departamentos (id, nombre) VALUES
(1, 'Ciencias de la Computación'),
(2, 'Matemáticas'),
(3, 'Física'),
(4, 'Literatura'),
(5, 'Historia');

INSERT INTO carreras (id, nombre, departamento_id) VALUES
(1, 'Ingeniería de Software', 1),
(2, 'Ciencias de Datos', 1),
(3, 'Matemáticas Aplicadas', 2),
(4, 'Literatura Universal', 4),
(5, 'Historia del Arte', 5);

INSERT INTO estudiantes (id, nombre, apellido, fecha_nacimiento, genero, carrera_id) VALUES
(1, 'Ana', 'González', '2001-03-10', 'F', 1),
(2, 'Luis', 'Fernández', '2000-07-22', 'M', 2),
(3, 'Marta', 'López', '2002-01-15', 'F', 3),
(4, 'Juan', 'Martínez', '1999-11-30', 'M', 1),
(5, 'Sofía', 'Rodríguez', '2001-05-25', 'F', 4),
(6, 'Carlos', 'Sánchez', '2000-12-05', 'M', 2),
(7, 'Lucía', 'Gómez', '2002-04-17', 'F', 3),
(8, 'Diego', 'Mendez', '2000-06-13', 'M', 1),
(9, 'Valentina', 'Ruiz', '2001-09-09', 'F', 5),
(10, 'Marco', 'Díaz', '1999-02-28', 'M', 5);

INSERT INTO instructores (id, nombre, apellido, fecha_contratacion, departamento_id) VALUES
(1, 'José', 'Pérez', '2010-09-01', 1),
(2, 'María', 'Silva', '2012-02-15', 2),
(3, 'Pedro', 'Gómez', '2008-06-10', 3),
(4, 'Laura', 'Torres', '2015-01-20', 4),
(5, 'Andrés', 'Morales', '2018-08-05', 5);

INSERT INTO cursos (id, nombre, creditos, departamento_id) VALUES
(1, 'Programación I', 3, 1),
(2, 'Estructuras de Datos', 4, 1),
(3, 'Álgebra Lineal', 3, 2),
(4, 'Cálculo Diferencial', 4, 2),
(5, 'Mecánica Clásica', 4, 3),
(6, 'Literatura Medieval', 2, 4),
(7, 'Historia del Renacimiento', 2, 5),
(8, 'Bases de Datos', 3, 1);

INSERT INTO inscripciones (id, estudiante_id, curso_id, semestre, calificacion) VALUES
(1,  1, 1, '2023A', 8.5),
(2,  1, 2, '2023A', 9.0),
(3,  2, 1, '2023A', 7.5),
(4,  2, 3, '2023B', 8.0),
(5,  3, 3, '2023A', 9.2),
(6,  3, 4, '2023A', 7.8),
(7,  4, 1, '2023B', 6.5),
(8,  4, 2, '2023B', 7.0),
(9,  5, 6, '2023A', 8.7),
(10, 5, 7, '2023A', 9.3),
(11, 6, 8, '2023B', 8.9),
(12, 6, 1, '2024A', 7.4),
(13, 7, 3, '2024A', 8.1),
(14, 7, 4, '2024B', 8.4),
(15, 8, 5, '2024B', 7.9),
(16, 8, 8, '2023B', 8.6),
(17, 9, 7, '2023B', 9.0),
(18, 9, 5, '2024A', 9.1),
(19, 10,7, '2024A', 8.3),
(20, 10,6, '2024B', 7.6);

delete from inscripciones where id = 22;

select * from estudiantes
