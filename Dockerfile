# Usa la imagen base liviana solicitada
FROM python:3.12-slim

# Crea un usuario no root por seguridad
RUN useradd -m casino_user

# Establece el directorio de trabajo
WORKDIR /app

# Copia e instala dependencias primero (aprovecha la caché de Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copia el resto del código
COPY . .

# Da permisos al usuario no root sobre la carpeta
RUN chown -R casino_user:casino_user /app

# Cambia al usuario no root
USER casino_user

# Expone el puerto correcto (CAMBIAR SEGÚN EL SERVICIO: 8004, 8005 o 8006)
EXPOSE 8004

# Arranca la aplicación con uvicorn
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8004"]
