# Retour d'expérience

Cette activité m'a permis de suivre le parcours complet d'une application conteneurisée, sous Windows avec Docker Desktop et WSL 2. J'ai d'abord manipulé des images et des conteneurs avec Alpine et Nginx. J'ai compris qu'une image est un modèle figé, tandis qu'un conteneur en est une instance que l'on peut démarrer, arrêter et supprimer.

Ma première difficulté a été de distinguer le terminal de Windows de celui d'un conteneur : j'ai tapé une commande Docker à l'intérieur d'Alpine, où elle n'existait pas. Depuis, je vérifie l'invite avant d'agir.

J'ai ensuite construit une image PHP/Apache avec un Dockerfile et ajouté une page d'informations. Le bind mount m'a montré qu'une modification peut être visible sans reconstruction, ce qui est pratique en développement. Pour la livraison, une image versionnée est préférable, car elle ne dépend pas des fichiers de mon poste.

Avec Docker Compose, un seul fichier décrit le service. J'ai déployé la version 1.1.0, vérifié son état de santé, puis je suis revenu à la version 1.0.0. Ce rollback m'a fait comprendre l'intérêt de tags précis et de la conservation des anciennes versions.

Enfin, j'ai publié les deux images sur Docker Hub en me connectant par le navigateur, sans écrire de mot de passe dans le projet. Pour progresser, j'aimerais automatiser la construction, les tests et la publication avec un pipeline d'intégration continue.
