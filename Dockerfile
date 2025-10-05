# Imagen base de Python
FROM python:3.12-slim

# Establecer directorio de trabajo
WORKDIR /app

# Copiar el archivo de requisitos
COPY requirements.txt .

# Actualizar pip y herramientas base
RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# Instalar las dependencias del proyecto
RUN pip install --no-cache-dir -r requirements.txt

# 🔹 Asegurar instalación de joblib explícitamente
RUN pip install --no-cache-dir joblib==1.4.2

# Copiar todo el código del proyecto
COPY . .

# Exponer el puerto del servidor
EXPOSE 8000

# Comando para iniciar la app (FastAPI o Flask)
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
