/* TRABAJO PRACTICO - MySQL Veterinaria "Patitas Felices"*/

-- EJERCICIO 1 – Base de Datos
CREATE DATABASE veterinaria_patitas_felices
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

-- EJERCICIO 2 – duenos
CREATE TABLE duenos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  direccion VARCHAR(100)
);

-- EJERCICIO 3 – mascotas (relacion con duenos)
CREATE TABLE mascotas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  especie VARCHAR(30) NOT NULL,
  fecha_nacimiento DATE,
  id_dueno INT NOT NULL,
FOREIGN KEY (id_dueno) REFERENCES duenos(id)
);

-- Buenas practicas: encuentra mas rapido dueño, mascota.
CREATE INDEX indice_mascotas_id_dueno ON mascotas (id_dueno);

-- EJERCICIO 4 –veterinarios
CREATE TABLE veterinarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  apellido VARCHAR(50) NOT NULL,
  matricula VARCHAR(20) NOT NULL UNIQUE,
  especialidad VARCHAR(50) NOT NULL
);

-- EJERCICIO 5 – historial_clinico
-- (ON DELETE CASCADE)
CREATE TABLE historial_clinico (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_mascota INT NOT NULL,
  id_veterinario INT NOT NULL,
  fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  descripcion VARCHAR(250) NOT NULL,
 FOREIGN KEY (id_mascota) REFERENCES mascotas(id)
    ON DELETE CASCADE,
  FOREIGN KEY (id_veterinario) REFERENCES veterinarios(id)
);
CREATE INDEX indice_historial_clinico_id_mascota ON historial_clinico (id_mascota);
CREATE INDEX indice_historial_clinico_id_veterinario ON historial_clinico (id_veterinario);

-- EJERCICIO 6 – Insertar registros
-- duenos 
INSERT INTO duenos (nombre, apellido, telefono, direccion) VALUES
('Lorenzo', 'Chamorro', '11-2222-3333', 'CABA'),
('Delia', 'Garcia', '11-0000-0000', 'Olivos'),
('Gonzalo', 'Bravo', '11-5555-1111', 'Vicente Lopez');

-- mascotas
INSERT INTO mascotas (nombre, especie, fecha_nacimiento, id_dueno) VALUES
('Oso', 'Perro', '2021-08-20', 1),
('Pelusa', 'gato', '2020-05-10', 1),
('Negro', 'Perro',  '2019-11-01', 3);

--veterinarios 
INSERT INTO veterinarios (nombre, apellido, matricula, especialidad) VALUES
('Carla', 'Rivas', 'MAT-1234', 'Clinica general'),
('Diego', 'Suarez', 'MAT-5678', 'Dermatologia');

--historial clinico
INSERT INTO historial_clinico (id_mascota, id_veterinario, fecha_registro, descripcion) VALUES
(1, 1, '2025-12-10 10:30:00', 'Control general. Buen estado. Se recomienda dieta balanceada.'),
(2, 2, '2025-12-11 18:15:00', 'Dermatitis leve. Se indica shampoo medicado por 10 dias.'),
(3, 1, '2025-12-12 09:00:00', 'Vacunacion anual. Sin complicaciones.');

-- EJERCICIO 7 – Actualizar registros 
-- 7.1 actualizar direccion
UPDATE duenos
SET duenos.direccion = 'Campana'
WHERE duenos.id = 1;

-- 7.2 Actualizar la especialidad
UPDATE veterinarios
SET veterinarios.especialidad = 'Cirugia'
WHERE veterinarios.matricula = 'MAT-5678';

-- 7.3 Editar la descripcion 

UPDATE historial_clinico
SET historial_clinico.descripcion = 'Ulcera externa, dado derecho altura de segunda costilla. Se indica cirujia.'
WHERE historial_clinico.id = 1;


-- CAMBIO QUE HICIMOS ( mal registrado):
-- Cambiar el dueno de la mascota con id = 2 a Delia Garcia

UPDATE mascotas
SET
  mascotas.id_dueno = (SELECT duenos.id FROM duenos WHERE duenos.nombre = 'Delia' AND duenos.apellido = 'Garcia'),
  mascotas.especie = 'Perro'
WHERE mascotas.id = 2;

-- EJERCICIO 8 – Eliminar en cascada

-- Elegimos borrar la mascota con id = 3 (Negro) para demostrar cascada

-- ANTES: de eliminar
SELECT
  mascotas.id,
  mascotas.nombre,
  mascotas.especie,
  mascotas.fecha_nacimiento,
  mascotas.id_dueno
FROM mascotas
WHERE mascotas.id = 3;

SELECT
  historial_clinico.id,
  historial_clinico.id_mascota,
  historial_clinico.id_veterinario,
  historial_clinico.fecha_registro,
  historial_clinico.descripcion
FROM historial_clinico
WHERE historial_clinico.id_mascota = 3;

DELETE FROM mascotas
WHERE mascotas.id = 3;

-- DESPUES: 
SELECT
  mascotas.id,
  mascotas.nombre,
  mascotas.especie,
  mascotas.fecha_nacimiento,
  mascotas.id_dueno
FROM mascotas
WHERE mascotas.id = 3;

--  el historial clinico desaparecio automaticamente (ON DELETE CASCADE del ejerciio 5 )
SELECT
  historial_clinico.id,
  historial_clinico.id_mascota,
  historial_clinico.id_veterinario,
  historial_clinico.fecha_registro,
  historial_clinico.descripcion
FROM historial_clinico
WHERE historial_clinico.id_mascota = 3;

-- EJERCICIO 9 – Consulta con combinacion simple (JOIN)
SELECT
  mascotas.nombre AS nombre_de_la_mascota,
  mascotas.especie AS especie,
  CONCAT(duenos.nombre, ' ', duenos.apellido) AS nombre_completo_del_dueno
FROM mascotas
JOIN duenos ON duenos.id = mascotas.id_dueno
ORDER BY mascotas.nombre;


-- EJERCICIO 10 – Consulta con combinacion multiple (JOIN) 
SELECT
  mascotas.nombre AS nombre_de_la_mascota,
  mascotas.especie AS especie,
  CONCAT(duenos.nombre, ' ', duenos.apellido) AS nombre_completo_del_dueno,
  CONCAT(veterinarios.nombre, ' ', veterinarios.apellido) AS nombre_completo_del_veterinario,
  historial_clinico.fecha_registro,
  historial_clinico.descripcion
FROM historial_clinico
JOIN mascotas ON mascotas.id = historial_clinico.id_mascota
JOIN duenos ON duenos.id = mascotas.id_dueno
JOIN veterinarios ON veterinarios.id = historial_clinico.id_veterinario
ORDER BY historial_clinico.fecha_registro DESC;
