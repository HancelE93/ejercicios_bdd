
drop table estudiantes

-- Parte 1 — Crear la Tabla

create table estudiantes(

	id_estudiante INT not null,
	nombres VARCHAR(50),
	apellidos VARCHAR(50),
	edad INT,
	curso VARCHAR(50),
	fecha_registro VARCHAR(10),
	

	-- Parte 2 — Llave Primaria
	constraint estudiantes_pk primary key(id_estudiante) 
)


-- Parte 3 — Inserción de Datos
INSERT INTO estudiantes VALUES (1, 'Juan', 'Perez', 20, 'Programacion', '2026-01-10');
INSERT INTO estudiantes VALUES (2, 'Daniel', 'Espin', 25, 'Base de datos', '2026-02-20');
INSERT INTO estudiantes VALUES (3, 'Danna', 'Garcia', 30, 'React Native', '2025-08-12');
INSERT INTO estudiantes VALUES (4, 'Erika', 'Oritz', 22, 'Analisi de datos', '2025-09-18');
INSERT INTO estudiantes VALUES (5, 'Salome', 'Garcia', 45, 'React Native', '2025-11-25');
INSERT INTO estudiantes VALUES (6, 'Felipe', 'Quitana', 35, 'Analisi de datos', '2025-12-01');
INSERT INTO estudiantes VALUES (7, 'Erikc', 'Slazar', 57, 'Base de datos', '2026-03-01');
INSERT INTO estudiantes VALUES (8, 'David', 'Romero', 28, 'Analisi de datos', '2026-01-09');
INSERT INTO estudiantes VALUES (9, 'Juliana', 'Perez', 33, 'React Native', '2026-02-07');
INSERT INTO estudiantes VALUES (10, 'Steve', 'Viteri', 41, 'Programacion', '2025-11-29');
INSERT INTO estudiantes VALUES (11, 'Patricio', 'Espinoza', 18, 'React Native', '2025-10-05');
INSERT INTO estudiantes VALUES (12, 'Kevin', 'Tellez', 19, 'Base de datos', '2025-01-10');
INSERT INTO estudiantes VALUES (13, 'Anna', 'Romero', 31, 'React Native', '2026-01-02');
INSERT INTO estudiantes VALUES (14, 'Pamela', 'Valdiviezo', 32, 'Analisi de datos', '2026-04-24');
INSERT INTO estudiantes VALUES (15, 'Stefy', 'Viteri', 29, 'Programacion', '2025-11-26');


-- Parte 4 — Consultas SELECT
select * from estudiantes;
select nombres, curso from estudiantes;
select * from estudiantes where edad > 18;
select * from estudiantes where edad between  18 and 25;
select * from estudiantes where curso = 'Base de datos';
select * from estudiantes where fecha_registro > '2026-03-01';
select * from estudiantes where fecha_registro between '2026-01-01' and '2026-04-30';


-- Parte 5 — UPDATE
UPDATE estudiantes
SET curso = 'Inteligencia Artificial'
WHERE id_estudiante = 1;

UPDATE estudiantes
SET edad = 32 where apellidos  = 'Garcia';

UPDATE estudiantes
SET fecha_registro = '2026-05-11' where id_estudiante = 9;

UPDATE estudiantes
SET curso = 'Programacion',
    edad = 25,
    fecha_registro = '2026-04-01'
WHERE id_estudiante = 5;

UPDATE estudiantes
SET nombres = 'HAncel',
    edad = 32,
    fecha_registro = '2025-08-26'
WHERE id_estudiante = 1;

-- Parte 6 — DELETE
DELETE FROM estudiantes WHERE id_estudiante = 1;
DELETE FROM estudiantes WHERE curso = 'React NAtive';
DELETE FROM estudiantes WHERE id_estudiante = 6;
DELETE FROM estudiantes WHERE edad = 30;
DELETE FROM estudiantes WHERE edad = 25;

-- Parte 7 — Modificación de la Tabla
ALTER TABLE estudiantes
ADD COLUMN correo VARCHAR(100);

-- Parte 8 — Actualización de Scripts
-- Actulizar insert
INSERT INTO estudiantes VALUES (1, 'Juan', 'Perez', 20, 'Programacion', '2026-01-10','J@gmal.com');
INSERT INTO estudiantes VALUES (2, 'Daniel', 'Espin', 25, 'Base de datos', '2026-02-20','d@gmal.com');
INSERT INTO estudiantes VALUES (3, 'Danna', 'Garcia', 30, 'React Native', '2025-08-12','da@gmal.com');
INSERT INTO estudiantes VALUES (4, 'Erika', 'Oritz', 22, 'Analisi de datos', '2025-09-18','er@gmal.com');
INSERT INTO estudiantes VALUES (5, 'Salome', 'Garcia', 45, 'React Native', '2025-11-25','ssa@gmal.com');
INSERT INTO estudiantes VALUES (6, 'Felipe', 'Quitana', 35, 'Analisi de datos', '2025-12-01','fe@gmal.com');
INSERT INTO estudiantes VALUES (7, 'Erikc', 'Slazar', 57, 'Base de datos', '2026-03-01','rerik@gmal.com');
INSERT INTO estudiantes VALUES (8, 'David', 'Romero', 28, 'Analisi de datos', '2026-01-09','dav@gmal.com');
INSERT INTO estudiantes VALUES (9, 'Juliana', 'Perez', 33, 'React Native', '2026-02-07','julia@gmal.com');
INSERT INTO estudiantes VALUES (10, 'Steve', 'Viteri', 41, 'Programacion', '2025-11-29','Ste@gmal.com');
INSERT INTO estudiantes VALUES (11, 'Patricio', 'Espinoza', 18, 'React Native', '2025-10-05','pat@gmal.com');
INSERT INTO estudiantes VALUES (12, 'Kevin', 'Tellez', 19, 'Base de datos', '2025-01-10','kevi@gmal.com');
INSERT INTO estudiantes VALUES (13, 'Anna', 'Romero', 31, 'React Native', '2026-01-02','anna@gmal.com');
INSERT INTO estudiantes VALUES (14, 'Pamela', 'Valdiviezo', 32, 'Analisi de datos', '2026-04-24','pam@gmal.com');
INSERT INTO estudiantes VALUES (15, 'Stefy', 'Viteri', 29, 'Programacion', '2025-11-26','@gmal.com');

-- Actulizar algunos update
UPDATE estudiantes
SET curso = 'IA',
    correo = 'nuevo@gmail.com'
WHERE id_estudiante = 8;

UPDATE estudiantes
SET curso = 'Cyber seguridad',
    correo = 'cyber@gmail.com'
WHERE id_estudiante = 4;

UPDATE estudiantes
SET correo = 'juan@gmail.com'
WHERE id_estudiante = 1;

UPDATE estudiantes
SET curso = 'Ciberseguridad',
    correo = 'daniel@gmail.com'
WHERE id_estudiante = 2;

UPDATE estudiantes
SET edad = 26,
    correo = 'danna@gmail.com'
WHERE id_estudiante = 3;

UPDATE estudiantes
SET curso = 'Inteligencia Artificial',
    fecha_registro = '2026-05-11',
    correo = 'erika@gmail.com'
WHERE id_estudiante = 4;

-- actulizatr alugunos select
SELECT nombres, curso, correo
FROM estudiantes;

SELECT correo
FROM estudiantes;

SELECT *
FROM estudiantes
WHERE correo = 'juan@gmail.com';

SELECT nombres, apellidos, correo
FROM estudiantes
WHERE curso = 'Programacion';

-- Parte 9 — Consultas con Fechas
-- 1. Mostrar estudiantes registrados después de 2026-02-01
SELECT *
FROM estudiantes
WHERE fecha_registro > '2026-02-01';

-- 2. Mostrar estudiantes registrados antes de 2026-05-01
SELECT *
FROM estudiantes
WHERE fecha_registro < '2026-05-01';

-- 3. Mostrar estudiantes registrados entre dos fechas
SELECT *
FROM estudiantes
WHERE fecha_registro BETWEEN '2026-01-01' AND '2026-04-30';

-- 4. Mostrar estudiantes registrados exactamente en 2026-03-15
SELECT *
FROM estudiantes
WHERE fecha_registro = '2026-03-15';

-- 5. Mostrar estudiantes del curso “Programacion” registrados después de 2026-01-01
SELECT *
FROM estudiantes
WHERE curso = 'Programacion'
AND fecha_registro > '2026-01-01';