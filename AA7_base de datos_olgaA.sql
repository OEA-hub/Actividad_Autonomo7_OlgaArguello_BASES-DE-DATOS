-- base de datos
CREATE DATABASE universidad;
USE universidad;

-- tabla de estudiantes
CREATE TABLE estudiantes(
	id INT PRIMARY KEY AUTO_INCREMENT,
	nombre varchar(50),
	edad INT,
	carrera VARCHAR (50)

);

-- registros insertados
INSERT INTO estudiantes (nombre, edad, carrera) VALUES
('Ana Torres', 20, 'Ingeniería'),
('Luis Pérez', 23, 'Ciencias de Datos'),
('María Gómez', 19, 'Medicina'),
('Carlos Ruiz', 20, 'Derecho'),
('Sofía López', 22, 'Ingeniería');

SELECT * FROM estudiantes;

-- seleccion de mayores de 21 anos
SELECT nombre, edad 
FROM estudiantes 
WHERE edad > 21;


-- modificacion de edad con UPDATE
UPDATE estudiantes SET edad = 21 WHERE id = 2;

SELECT * FROM estudiantes;



-- funciones agregadas
-- Cuantos estudiantes hay registrados?
SELECT COUNT(*) AS total_estudiantes FROM estudiantes;
-- suma de todas las edades
SELECT SUM (edad) AS suma_edades FROM estudiantes;
-- edad promedio
SELECT AVG (edad) AS suma_promedio FROM estudiantes;
-- edad maxima y minima
SELECT MAX(edad) AS edad_maxima, MIN(edad) AS edad_minima FROM estudiantes;
SELECT COUNT(*) AS total, SUM(edad) AS suma, AVG(edad) AS promedio, MAX(edad) AS maxima, MIN(edad) AS minima FROM estudiantes;


-- 4. TRANSACCION
USE universidad;
START TRANSACTION;
UPDATE estudiantes
SET carrera = 'Ciencia de Datos'
WHERE id = 2;

UPDATE estudiantes
SET edad = edad+1
WHERE id = 2;

COMMIT;
SELECT * FROM estudiantes WHERE id = 2;











