# 🏭 Guide Installation Complète - DMPlastiControl

## 🎯 Prérequis

### Pour tous
- Git installé
- 4 GB RAM minimum
- 10 GB espace disque

### Option Docker (Recommandé)
- Docker Desktop (https://www.docker.com/products/docker-desktop)
- Docker Compose (inclus avec Docker Desktop)
- ✅ Windows 10+ / Mac / Linux

### Option Manuelle
- Node.js 18+ (https://nodejs.org/)
- PostgreSQL 14+ (https://www.postgresql.org/download/)
- Redis (https://redis.io/download)

## 🚀 Installation avec Docker (SIMPLE - 3 minutes)

### Étape 1 : Installer Docker

**Windows/Mac :**
1. Télécharger Docker Desktop : https://www.docker.com/products/docker-desktop
2. Installer et redémarrer
3. Vérifier : `docker --version`

**Linux :**
```bash
sudo apt-get update
sudo apt-get install docker-ce docker-compose
```

### Étape 2 : Cloner et Lancer

```bash
# Cloner le projet
git clone https://github.com/donmedi147-design/dmplasticontrol-web.git
cd dmplasticontrol-web

# Copier la configuration
cp .env.example .env

# Lancer tout (3-5 minutes la première fois)
docker-compose up -d

# Vérifier que tout fonctionne
docker-compose ps
```

### Étape 3 : Accès

- **Web Application** : http://localhost:3000
- **API Backend** : http://localhost:5000
- **Base de Données** : localhost:5432
- **Cache Redis** : localhost:6379

### Authentification par défaut

```
Email : admin@dmplasti.com
Motdepasse : Admin123!Plasti
```

### Arrêter

```bash
docker-compose down
```

### Redémarrer

```bash
docker-compose restart
```

### Voir les logs

```bash
# Tous
docker-compose logs -f

# Frontend seulement
docker-compose logs -f frontend

# Backend seulement
docker-compose logs -f backend

# Base de données
docker-compose logs -f postgres
```

---

## 💻 Installation Manuelle (Sans Docker)

### Étape 1 : Installer les dépendances

**PostgreSQL :**

Windows/Mac: Télécharger depuis https://www.postgresql.org/download/

Linux:
```bash
sudo apt-get install postgresql postgresql-contrib
sudo service postgresql start
```

**Redis :**

Windows: Télécharger depuis https://github.com/microsoftarchive/redis/releases

Mac:
```bash
brew install redis
brew services start redis
```

Linux:
```bash
sudo apt-get install redis-server
sudo service redis-server start
```

**Node.js :**

Télécharger et installer depuis https://nodejs.org/ (LTS 18+)

### Étape 2 : Créer la base de données

```bash
# Se connecter à PostgreSQL
psql -U postgres

# Dans psql :
CREATE USER dmplasti_user WITH PASSWORD 'SecurePass123!Plasti';
CREATE DATABASE dmplasticontrol OWNER dmplasti_user;
\q

# Initialiser le schéma
psql -U dmplasti_user -d dmplasticontrol -f database/init.sql
```

### Étape 3 : Backend

```bash
cd backend

# Copier la configuration
cp .env.example .env

# Installer les dépendances
npm install

# Lancer
npm run dev

# Le serveur démarre sur http://localhost:5000
```

### Étape 4 : Frontend (nouveau terminal)

```bash
cd frontend

# Copier la configuration
cp .env.example .env

# Installer les dépendances
npm install

# Lancer
npm start

# L'app démarre sur http://localhost:3000
```

### Identifiants

```
Email : admin@dmplasti.com
Motdepasse : Admin123!Plasti
```

---

## 🖥️ Installation Application Desktop

### Télécharger et installer

```bash
git clone https://github.com/donmedi147-design/dmplasticontrol-desktop.git
cd dmplasticontrol-desktop

npm install
npm start
```

Un installeur Windows/Mac/Linux sera généré automatiquement.

---

## ⚙️ Configuration Avancée

### Variables d'environnement (.env)

```env
# SERVER
PORT=5000
FRONTEND_URL=http://localhost:3000

# DATABASE
DATABASE_URL=postgresql://user:password@host:5432/dbname

# JWT
JWT_SECRET=votre-clé-secrète-change-en-prod
JWT_EXPIRATION=24h

# REDIS
REDIS_URL=redis://localhost:6379

# EMAIL (pour notifications)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=votre-email@gmail.com
SMTP_PASSWORD=votre-mot-de-passe
```

### Performance

Pour améliorer les performances en production :

```bash
# Backend
NODE_ENV=production npm start

# Frontend
REACT_APP_API_URL=https://api.votredomaine.com npm run build
```

---

## 🔧 Troubleshooting

### Docker ne démarre pas

```bash
# Vérifier les logs
docker-compose logs

# Purger et recommencer
docker-compose down -v
docker-compose up -d
```

### Erreur de connexion BD

```bash
# Vérifier PostgreSQL
docker-compose logs postgres

# Réinitialiser la base
docker-compose exec postgres psql -U dmplasti_user -d dmplasticontrol -f /database/init.sql
```

### Port déjà utilisé

```bash
# Modifier dans docker-compose.yml ou .env
PORT=5001  # au lieu de 5000
```

### Performance lente

```bash
# Augmenter les ressources Docker
# Préférences Docker Desktop -> Resources
# RAM: 4+ GB, CPU: 2+ cores
```

---

## 📱 Premier Accès

### 1. Aller sur http://localhost:3000

### 2. Se connecter avec

```
Email : admin@dmplasti.com
Motdepasse : Admin123!Plasti
```

### 3. Créer vos comptes opérateurs

1. Aller dans **Paramètres > Utilisateurs**
2. Cliquer **Ajouter Utilisateur**
3. Remplir le formulaire
4. Assigner le **profil** (Votre poste = Responsable Mix)
5. Sauvegarder

### 4. Commencer à utiliser

- Dashboard principal
- Saisir données machines
- Analyser performance
- Générer rapports

---

## 📚 Documentation

- **Architecture** : `/docs/ARCHITECTURE.md`
- **API** : `/docs/API.md`
- **DB** : `/docs/DATABASE.md`
- **User Manual** : `/docs/USER_MANUAL.md`

---

## 🆘 Aide

**Email Support** : donmedi147-design@github.com  
**Issues GitHub** : https://github.com/donmedi147-design/dmplasticontrol-web/issues  
**Documentation** : Voir `/docs` du projet  

---

**Vous êtes prêt !** 🚀

Votre plateforme DMPlastiControl est maintenant en place et prête à booster votre production !