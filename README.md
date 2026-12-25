# TP Docker PHP/Apache

Mini-application PHP servie par Apache dans un conteneur, livrée en deux versions.

Auteur : Kouassi Kouadio Tahirou

Images publiées : https://hub.docker.com/r/kouassi212/mon-app-php/tags

## Prérequis

- Windows 10 ou 11 avec WSL 2
- Docker Desktop démarré
- PowerShell
- Le port 8080 libre

## Contenu

| Élément | Rôle |
|---|---|
| `index.php` | Page d'accueil (version, conteneur, date, version PHP) |
| `info.php` | Informations non sensibles sur l'application |
| `health.php` | Contrôle de santé au format JSON |
| `Dockerfile` | Construction de l'image (PHP 8.2 et Apache) |
| `.dockerignore` | Fichiers exclus de la construction |
| `compose.yaml` | Description du service |
| `.env.example` | Modèle de configuration (`APP_VERSION`, `APP_PORT`) |
| `docs/` | Procédure de déploiement et retour d'expérience |
| `preuves/` | Captures d'écran |

## Lancement

Dans PowerShell, depuis le dossier du projet, récupérer les deux images publiées :

```powershell
docker pull kouassi212/mon-app-php:1.0.0
docker pull kouassi212/mon-app-php:1.1.0
docker tag kouassi212/mon-app-php:1.0.0 mon-app-php:1.0.0
docker tag kouassi212/mon-app-php:1.1.0 mon-app-php:1.1.0
Copy-Item .env.example .env
docker compose up -d --no-build
```

## Adresses de test

- http://localhost:8080/
- http://localhost:8080/info.php
- http://localhost:8080/health.php

## Arrêt

```powershell
docker compose down
```

Le déploiement, le diagnostic, la mise à jour, le rollback et le nettoyage sont décrits dans [docs/procedure-deploiement.md](docs/procedure-deploiement.md).
