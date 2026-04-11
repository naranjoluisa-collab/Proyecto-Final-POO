==========================================
Centro de Entrenamiento E-Sports:
=========================================

## Stack Técnico:
* Backend: Django 6.0.3 + Django REST Framework 3.15.2
* Base de Datos: MySQL 8.0
* Documentación API: drf-spectacular (Swagger/OpenAPI 3.0)
* Frontend: HTML5 + CSS3 + JavaScript Vanilla
* CORS: django-cors-headers
-----------------------------------------------

## Endpoints Públicos (API REST):
Método	           URL	         Descripción

* GET	/api/v1/plataformas/	Listar plataformas

* POST	/api/v1/plataformas/	Crear plataforma

* PUT	/api/v1/plataformas/{id}/	Editar plataforma

* DELETE	/api/v1/plataformas/{id}/	Eliminar plataforma

* GET	/api/v1/juegos/	Listar juegos

* POST	/api/v1/juegos/	Crear juego

* PUT	/api/v1/juegos/{id}/	Editar juego

* DELETE	/api/v1/juegos/{id}/	Eliminar juego

* GET	/api/v1/equipos/	Listar equipos

* POST	/api/v1/equipos/	Crear equipo

* PUT	/api/v1/equipos/{id}/	Editar equipo

* DELETE	/api/v1/equipos/{id}/	Eliminar equipo
-------------------------------------------------------

## URLs del Proyecto:

* API: http://127.0.0.1:8000/api/v1/
* Documentación Swagger: http://127.0.0.1:8000/docs/
* Admin: http://127.0.0.1:8000/admin/
* Frontend: Abrir frontend/index.html en navegador
-------------------------------------------------------

## Instalación:

* Clonar el repositorio
* git clone <url-del-repo>cd Py-Django
* Crear entorno virtual e instalar dependencias:

bash

python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt

* Configurar variables de entorno:

bash

copy .env.example .env
# Editar .env con tus credenciales de MySQL

* Crear base de datos y cargar datos:

bash

mysql -u root -p < database/script_final_mysql.sql

* Ejecutar migraciones:

bash

python manage.py migrate --fake

* Crear superusuario:

bash

python manage.py createsuperuser

* Iniciar servidor:

bash

python manage.py runserver
--------------------------------------------------

## Abrir frontend
Abrir frontend/index.html en el navegador.

-------------------------------------------------

## Paso 7: Commit

```bash
git add .
git commit -m "Fix: gitignore, sacar .env y pycache, renombrar archivos, mejorar README"