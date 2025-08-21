-- 1. Crear la base de datos y seleccionarla
CREATE DATABASE practica_sql;
USE practica_sql;

-- 2. Crear tablas
CREATE TABLE departamentos (
  id INT PRIMARY KEY,
  nombre VARCHAR(100)
);

CREATE TABLE carreras (
  id INT PRIMARY KEY,
  nombre VARCHAR(100),
  departamento_id INT,
  FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);

CREATE TABLE estudiantes (
  id INT PRIMARY KEY,
  nombre VARCHAR(50),
  apellido VARCHAR(50),
  fecha_nacimiento DATE,
  genero ENUM('M','F'),
  carrera_id INT,
  FOREIGN KEY (carrera_id) REFERENCES carreras(id)
);

CREATE TABLE instructores (
  id INT PRIMARY KEY,
  nombre VARCHAR(50),
  apellido VARCHAR(50),
  fecha_contratacion DATE,
  departamento_id INT,
  FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);

CREATE TABLE cursos (
  id INT PRIMARY KEY,
  nombre VARCHAR(100),
  creditos INT,
  departamento_id INT,
  FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);

CREATE TABLE inscripciones (
  id INT PRIMARY KEY,
  estudiante_id INT,
  curso_id INT,
  semestre VARCHAR(10),
  calificacion DECIMAL(3,1),
  FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id),
  FOREIGN KEY (curso_id) REFERENCES cursos(id)
);
