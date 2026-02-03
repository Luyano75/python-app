# Étape 1: Partir d'une image Python officielle et légère
FROM python:3.9-slim

# Étape 2: Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Étape 3: Copier le fichier des dépendances et les installer
# (On fait ça avant de copier le reste pour profiter du cache Docker)
COPY requirements.txt .
RUN pip install -r requirements.txt

# Étape 4: Copier le reste du code de l'application
COPY . .

# Étape 5: Indiquer le port sur lequel l'application va tourner
EXPOSE 5000

# Étape 6: La commande pour démarrer l'application quand le conteneur se lance
CMD ["flask", "run", "--host=0.0.0.0"]