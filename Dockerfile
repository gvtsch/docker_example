# Basis-Image
FROM python:3.9-slim
# Arbeitsverzeichnis im Container
WORKDIR /app
# Abhängigkeiten kopieren
COPY requirements.txt .
# Abhängigkeiten installieren
RUN pip install -r requirements.txt
# Code kopieren
COPY . .
# Container-Port freigeben
EXPOSE 5000
# Befehl zum Starten der App
CMD ["python", "app.py"]