# API REST con FastAPI - Agenda de Contactos

Una API REST completa para gestionar una agenda de contactos usando FastAPI, SQLAlchemy y MySQL.

## Características

- ✅ CRUD completo (Create, Read, Update, Delete)
- ✅ Base de datos MySQL con SQLAlchemy ORM
- ✅ Validación de datos con Pydantic
- ✅ Documentación automática (Swagger UI y ReDoc)
- ✅ Variables de entorno para configuración
- ✅ Manejo de errores y excepciones

## Requisitos Previos

- Python 3.9+
- MySQL Server
- Anaconda (opcional pero recomendado)

## Instalación

### 1. Crear y activar entorno virtual

```bash
# Con Anaconda
conda create -n webdevpy python=3.9
conda activate webdevpy

# O con venv
python -m venv venv
source venv/bin/activate  # En Windows: venv\Scripts\activate
```

### 2. Instalar dependencias

```bash
pip install -r requirements.txt
```

### 3. Configurar MySQL

```sql
-- Conectarse a MySQL
mysql -u root -p

-- Crear base de datos
CREATE DATABASE agenda_db;

-- Crear usuario (opcional)
CREATE USER 'agenda_user'@'localhost' IDENTIFIED BY 'password123';
GRANT ALL PRIVILEGES ON agenda_db.* TO 'agenda_user'@'localhost';
FLUSH PRIVILEGES;
```

### 4. Configurar variables de entorno

Edita el archivo `.env` con tus credenciales de MySQL:

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=agenda_user
DB_PASSWORD=password123
DB_NAME=agenda_db
DEBUG=True
```

## Estructura del Proyecto

```
FastAPI/
│
├── app/
│   ├── __init__.py
│   ├── main.py          # Endpoints de la API
│   ├── database.py      # Configuración de la base de datos
│   ├── models.py        # Modelos SQLAlchemy
│   ├── schemas.py       # Esquemas Pydantic
│   └── crud.py          # Operaciones CRUD
│
├── .env                 # Variables de entorno
├── requirements.txt     # Dependencias
└── README.md           # Este archivo
```

## Ejecutar la Aplicación

```bash
# Desde la raíz del proyecto
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

La API estará disponible en: `http://localhost:8000`

## Documentación

- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## Endpoints Disponibles

### Raíz
- `GET /` - Mensaje de bienvenida
- `GET /health` - Health check

### Personas
- `POST /personas/` - Crear nueva persona
- `GET /personas/` - Obtener todas las personas
- `GET /personas/{persona_id}` - Obtener persona por ID
- `PUT /personas/{persona_id}` - Actualizar persona
- `DELETE /personas/{persona_id}` - Eliminar persona

## Ejemplos de Uso

### Crear una persona

```bash
curl -X POST "http://localhost:8000/personas/" \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Juan",
    "apellido": "Pérez",
    "email": "juan.perez@email.com",
    "telefono": "+1234567890",
    "direccion": "Calle Principal 123"
  }'
```

### Obtener todas las personas

```bash
curl -X GET "http://localhost:8000/personas/"
```

### Obtener persona por ID

```bash
curl -X GET "http://localhost:8000/personas/1"
```

### Actualizar persona

```bash
curl -X PUT "http://localhost:8000/personas/1" \
  -H "Content-Type: application/json" \
  -d '{
    "telefono": "+0987654321",
    "direccion": "Avenida Nueva 456"
  }'
```

### Eliminar persona

```bash
curl -X DELETE "http://localhost:8000/personas/1"
```

## Modelo de Datos

### Persona

| Campo       | Tipo     | Requerido | Descripción                |
|-------------|----------|-----------|----------------------------|
| id          | Integer  | Auto      | ID único (auto-generado)   |
| nombre      | String   | Sí        | Nombre de la persona       |
| apellido    | String   | Sí        | Apellido de la persona     |
| email       | String   | Sí        | Email (único)              |
| telefono    | String   | No        | Número de teléfono         |
| direccion   | Text     | No        | Dirección                  |
| created_at  | DateTime | Auto      | Fecha de creación          |
| updated_at  | DateTime | Auto      | Fecha de actualización     |

## Tecnologías Utilizadas

- **FastAPI** - Framework web moderno y rápido
- **SQLAlchemy** - ORM para Python
- **Pydantic** - Validación de datos
- **MySQL** - Base de datos relacional
- **Uvicorn** - Servidor ASGI

## Comandos Útiles

### Verificar estado de MySQL

```bash
# Linux/Mac
sudo systemctl status mysql

# Windows
net start mysql
```

### Conectarse a MySQL para ver datos

```bash
mysql -u agenda_user -p agenda_db

# Dentro de MySQL
USE agenda_db;
SHOW TABLES;
SELECT * FROM personas;
```

## Autor

Proyecto desarrollado siguiendo el tutorial de FastAPI para una agenda de contactos.

## Licencia

Este proyecto es de código abierto y está disponible para fines educativos.
