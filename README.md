# Rapport de Synthèse - Application Conteneurisée

### Schéma des interactions
* **Client (Navigateur)** -> **Frontend** : Le navigateur charge l'interface statique.
* **Frontend** -> **API (Node.js)** : Les requêtes JavaScript (`fetch`) sont redirigées par Nginx (Reverse Proxy) vers le service API interne sur le port 3000.
* **API** -> **Base de Données (PostgreSQL)** : L'API traite les données persistées dans PostgreSQL sur le port 5432.

### Description des services
1.  **Service Frontend (`front`)** : Serveur Nginx hébergeant des fichiers statiques et agissant comme reverse-proxy pour éviter les problèmes de CORS.
2.  **Service API (`api`)** : Application Node.js/Express exposant les routes `/status` et `/items`.
3.  **Service Base de données (`db`)** : Instance PostgreSQL initialisée automatiquement avec un script SQL.

---

## 2. Commandes Clés
Voici les commandes nécessaires pour gérer le cycle de vie de l'application.

### Pré-requis
* Créer un fichier `.env` à la racine contenant : `DB_USER`, `DB_PASSWORD`, `DB_NAME`.

### Déploiement
Lancer toute la stack (construction, création des réseaux et volumes, démarrage) :
```bash
docker compose up --build -d