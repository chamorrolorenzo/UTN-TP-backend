# TP MySQL - Veterinaria_Patitas_Felices"

## Objetivo

Diseñar e implementar una base de datos relacional en **MySQL** para administrar:

- Dueños de mascotas
- Mascotas y su relación con los dueños
- Veterinarios y sus especialidades
- Historial clínico (mascota + veterinario + fecha + descripción)

## Qué incluye el trabajo

El archivo SQL contiene, en orden:

1. Creación de la base de datos `veterinaria_patitas_felices`.

2. Creación de tablas:

   - `duenos`
   - `mascotas` (relacionada con `duenos`)
   - `veterinarios`
   - `historial_clinico` (relacionada con `mascotas` y `veterinarios`).

3. Inserción de datos de ejemplo:

   - 3 dueños
   - 3 mascotas
   - 2 veterinarios
   - 3 registros en historial clínico.

4. Actualizaciones (UPDATE):

   - Cambio de dirección de un dueño
   - Cambio de especialidad de un veterinario
   - Edición de descripción de un registro del historial clínico.

5. Eliminación (DELETE) + verificación:

   - Se elimina una mascota y se comprueba que sus registros del historial clínico se eliminan automáticamente (**ON DELETE CASCADE**).

6. Consultas:
   - JOIN simple (mascota + especie + nombre completo del dueño)
   - JOIN múltiple (historial clínico completo con dueño y veterinario), ordenado por fecha descendente

## Requisitos

- MySQL (recomendado: **XAMPP**)
- phpMyAdmin (incluido en XAMPP)

## Cómo ejecutar

### Opción A (recomendada): Importar el archivo

1. Iniciar **MySQL** desde XAMPP.
2. Abrir `http://localhost/phpmyadmin`
3. Ir a **Importar**
4. Seleccionar `veterinaria_patitas_felices.sql`
5. Ejecutar

## Archivos

- `veterinaria_patitas_felices.sql`: script completo del trabajo práctico.
- `README.md`: descripción e instrucciones.
