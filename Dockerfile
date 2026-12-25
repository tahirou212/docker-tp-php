FROM php:8.2-apache

# Informations descriptives de l'image
LABEL org.opencontainers.image.title="tp-docker-php" \
      org.opencontainers.image.description="Application pédagogique PHP Apache"

# Dossier de travail servi par Apache
WORKDIR /var/www/html

# Copie des pages de l'application
COPY index.php health.php info.php ./

# Droits donnés à l'utilisateur d'Apache
RUN chown -R www-data:www-data /var/www/html

# Port utilisé par Apache
EXPOSE 80

# Contrôle de santé toutes les 20 secondes
HEALTHCHECK --interval=20s --timeout=3s --start-period=10s --retries=3 \
  CMD curl -fsS http://localhost/health.php || exit 1