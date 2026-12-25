# Procédure de déploiement

Toutes les commandes se lancent dans PowerShell, depuis le dossier du projet.

## 1. Construction des images

La version 1.0.0 a été construite avant l'ajout de la ligne « Nouveauté 1.1.0 » dans `index.php`, et la version 1.1.0 après cet ajout :

```powershell
docker build --pull -t mon-app-php:1.0.0 .   # avant la modification
docker build -t mon-app-php:1.1.0 .          # après la modification
```

Le code fourni correspond à la version 1.1.0. Ne pas reconstruire le tag 1.0.0 à partir de ce code : utiliser l'image publiée (voir le README).

## 2. Développement avec un bind mount

```powershell
docker run -d --name serveur_php_dev -p 8080:80 --mount "type=bind,source=$((Get-Location).Path),target=/var/www/html" -e APP_VERSION=dev php:8.2-apache
docker rm -f serveur_php_dev
```

Les modifications sont visibles en actualisant le navigateur, sans reconstruire l'image. Ce mode est réservé au développement.

## 3. Déploiement de la version 1.1.0

```powershell
$env:APP_VERSION="1.1.0"
docker compose up -d --no-build
docker compose ps
Invoke-RestMethod http://localhost:8080/health.php
docker inspect tp-php-web-1 --format "{{.Config.Image}}"
```

Résultat attendu : service `healthy`, statut `ok`, image `mon-app-php:1.1.0`.

## 4. Rollback vers la version 1.0.0

```powershell
$env:APP_VERSION="1.0.0"
docker compose up -d --no-build
docker compose ps
Invoke-RestMethod http://localhost:8080/health.php
```

Résultat attendu : image `mon-app-php:1.0.0`, service `healthy`, et la ligne « Nouveauté 1.1.0 » n'apparaît plus.

## 5. Mise à jour

1. Modifier le code.
2. Construire un **nouveau** tag, par exemple `docker build -t mon-app-php:1.2.0 .`
3. Définir `$env:APP_VERSION="1.2.0"` puis lancer `docker compose up -d`.
4. Vérifier avec `health.php` et garder l'ancien tag pour le rollback.

## 6. Diagnostic

```powershell
docker compose ps
docker compose logs --tail 30 web
docker inspect tp-php-web-1 --format "{{json .State.Health}}"
docker exec tp-php-web-1 ls -la /var/www/html
docker port tp-php-web-1
```

| Problème | Vérification |
|---|---|
| Docker ne répond pas | Démarrer Docker Desktop, puis `docker context ls` |
| Port 8080 déjà utilisé | Changer `APP_PORT` dans `.env` (par exemple 8081) |
| Conteneur `unhealthy` | Consulter les journaux et l'état de santé |
| Mauvaise version affichée | Vérifier `$env:APP_VERSION`, prioritaire sur `.env` |

## 7. Publication

```powershell
docker tag mon-app-php:1.0.0 kouassi212/mon-app-php:1.0.0
docker tag mon-app-php:1.1.0 kouassi212/mon-app-php:1.1.0
docker login
docker push kouassi212/mon-app-php:1.0.0
docker push kouassi212/mon-app-php:1.1.0
docker logout
```

Empreintes publiées :

- 1.0.0 : `sha256:fbe360f837925af086134d818ab6dcbc03be615f684dff0bdadf53c2425d5637`
- 1.1.0 : `sha256:6a1c2160c247265da71f04d962b900eab1b90d3ac47519732287d18b7b97ba3d`

## 8. Nettoyage

```powershell
docker compose down
docker image rm mon-app-php:1.0.0 mon-app-php:1.1.0 kouassi212/mon-app-php:1.0.0 kouassi212/mon-app-php:1.1.0
docker image prune -f
Remove-Item Env:APP_VERSION -ErrorAction SilentlyContinue
```
