📦 Instalación Paso a Paso:

Proyecto-Final-POO/
├── manage.py
├── requirements.txt      ← CORREGIDO
├── README.md             ← COMPLETO
├── .env.example          ← NUEVO (sin contraseña real)
├── .gitignore            ← ASEGÚRATE DE TENERLO
├── esports/
│   ├── settings.py
│   └── ...
└── ...


Paso 1: Clonar el repositorio
git clone https://github.com/naranjoluisa-collab/Proyecto-Final-POO.gitcd 
cd Proyecto-Final-POO
Paso 2: Crear entorno virtual
bash

# Windows:
python -m venv venv
venv\Scripts\activate

# Linux/Mac:
python3 -m venv venv
source venv/bin/activate
Verás (venv) al inicio de tu terminal cuando esté activo

Paso 3: Instalar dependencias
bash

pip install -r requirements.txt
Paso 4: Configurar base de datos MySQL
Abrir MySQL y ejecutar:
sql

CREATE DATABASE esports_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
Copiar el archivo de configuración:
bash

copy .env.example .env
Editar .env con tus datos de MySQL:
env

DB_NAME=esports_db
DB_USER=root
DB_PASSWORD=tu_contraseña_aqui
DB_HOST=localhost
DB_PORT=3306
SECRET_KEY=genera-una-clave-secreta-aqui

Paso 5: Crear las tablas (Migraciones)
bash

python manage.py makemigrations
python manage.py migrate

Paso 6: Crear usuario administrador (opcional)
bash

python manage.py createsuperuser
Paso 7: ¡Ejecutar el proyecto!
bash

python manage.py runserver
Paso 8: Abrir en el navegador
text

http://127.0.0.1:8000

🛑 Detener el servidor
Presiona Ctrl + C en la terminal

🔄 Para ejecutar otra vez (después de instalado):

bash
cd PY-DJANGO
venv\Scripts\activate
python manage.py runserver

Autores:

Ana Mejia - Aprendiz SENA
Luisa Naranjo - Aprendiz SENA
Jhoam Funez - Aprendiz SENA
Juan Pablo Gonzalez - Aprendiz SENA

Estado del sistema: 🟢 Activo (Dorado Neón)