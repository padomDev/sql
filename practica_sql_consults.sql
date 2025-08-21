-- Ejericio 1
select * from estudiantes;

-- Ejercicio 2
select 
	e.nombre,
    e.apellido,
    c.nombre as carreras
from estudiantes e
inner join carreras c
on e.carrera_id = c.id;

-- Ejercicio 3
select 
	c.nombre as cursos,
    d.nombre as departamentos
from cursos c
inner join departamentos d
on c.departamento_id = d.id;

-- Ejercicio 4
select 
	e.nombre,
    e.apellido
from estudiantes e
inner join carreras c
on e.carrera_id = c.id
inner join departamentos d
on c.departamento_id = d.id
inner join cursos s
on d.id = s.departamento_id
where s.nombre like 'Programación I';

-- Ejercicio 5
select
	e.nombre,
    e.apellido,
    avg(i.calificacion)
from estudiantes e   
inner join  inscripciones i
on i.estudiante_id = e.id
group by e.nombre, e.apellido;

-- Ejercicio 6
select 
	s.nombre,
    avg(i.calificacion)
from cursos s
inner join inscripciones i
on i.curso_id = s.id
group by s.nombre;

-- Ejercicio 7
select
	e.nombre,
    e.apellido
from estudiantes e 
inner join  inscripciones i
on i.estudiante_id = e.id
group by e.nombre, e.apellido
having avg(i.calificacion) > 8.0;

-- Ejercicio 8
select 
	s.nombre
from cursos s
left join inscripciones i
on i.curso_id = s.id
where i.estudiante_id = null;

-- Ejercicio 9
select
	e.nombre
from estudiantes e
left join inscripciones i
on e.id = i.estudiante_id
where i.curso_id = null;

-- Ejercicio 10
select
	n.nombre
    


    




