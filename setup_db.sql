-- Script para configurar la base de datos MySQL

-- Crear base de datos
CREATE DATABASE IF NOT EXISTS agenda_db;

-- Crear usuario (si no existe)
CREATE USER IF NOT EXISTS 'agenda_user'@'localhost' IDENTIFIED BY 'password123';

-- Otorgar privilegios
GRANT ALL PRIVILEGES ON agenda_db.* TO 'agenda_user'@'localhost';

-- Aplicar cambios
FLUSH PRIVILEGES;

-- Usar la base de datos
USE agenda_db;

-- Mostrar confirmación
SELECT 'Base de datos configurada correctamente' AS mensaje;
