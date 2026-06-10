# 🏭 DMPlastiControl - Plateforme Complète

**Système professionnel de suivi de performance industriel** pour transformation plastique PEHD/PET

## ✨ Fonctionnalités Principales

✅ Suivi temps réel des 10 machines PEHD + 1 souffleuse PET  
✅ Gestion complète du mélange (séchage, recyclage, colorants)  
✅ Base de données centralisée multiservices  
✅ Analyse avancée et reporting automatisé  
✅ Profils d'accès multiples avec permissions granulaires  
✅ Dashboard intuitif avec design moderne  
✅ Alertes en temps réel  
✅ Installable Windows/Mac/Linux  

## 🔑 Vos Profils Utilisateur

| Profil | Accès | Fonctionnalités |
|--------|-------|------------------|
| **Opérateur Machines** | Saisie production | Temps réel machines, qualité |
| **Responsable Mix** (VOTRE POSTE) | Gestion complète mix | ⭐ Dashboard mix privé, analyses solutions, suivi matières |
| **HSE** | Suivi sécurité | Incidents, contrôles, conformité |
| **GDS** | Gestion stocks | Inventaire, mouvements, recyclage |
| **Qualité** | Contrôle qualité | Défauts, conformité, traçabilité |
| **Production** | Supervision | Analytics, rapports, tendances |
| **Hiérarchie** | Décisionnel | KPIs, budget, stratégie |
| **Admin** | Complet | Configuration système, utilisateurs |

## 📦 Contenu du Package

```
DMPlastiControl/
├── 📱 dmplasticontrol-web/        # Application Web (React)
├── 🖥️ dmplasticontrol-desktop/     # Application Desktop (Electron)
├── 📚 docs/                        # Documentation complète
├── 🐳 docker-compose.yml          # Configuration conteneurisation
├── 📝 INSTALLATION.md              # Guide installation
└── README.md                       # Documentation principale
```

## 🚀 Installation Rapide

### Option 1 : Docker (Recommandé - 2 minutes)

```bash
git clone https://github.com/donmedi147-design/dmplasticontrol-web.git
cd dmplasticontrol-web
docker-compose up -d

# Accédez à : http://localhost:3000
# Identifiants : admin@dmplasti.com / Admin123!Plasti
```

### Option 2 : Installation Manuelle

```bash
# Frontend
cd frontend
npm install
npm start

# Backend (nouveau terminal)
cd backend
npm install
npm run dev
```

### Option 3 : Application Desktop

```bash
git clone https://github.com/donmedi147-design/dmplasticontrol-desktop.git
cd dmplasticontrol-desktop
npm install
npm start
```

## 📊 Tableaux de Bord Principaux

### 🎯 Tableau de Bord Responsable Mix (VOTRE POSTE)

**Suivi Production Mix :**
- État température séchage en temps réel
- Humidité initiale/finale
- Compositions actuelles
- Durée séchage

**Gestion Matières :**
- Stock recyclé blanc disponible
- Colorants en stock
- Matières vierges
- Alertes stock min

**Analyse & Solutions :**
- Rendement séchage (graphique)
- Problèmes identifiés (derniers 7 jours)
- Solutions proposées avec efficacité
- Suggestions intelligentes

**Rapports Mix :**
- Composition des lots produits
- Coûts matières
- Performance séchage
- Recommandations

### 📱 Autres Dashboards

**Opérateur Machines :**
- Production temps réel (pièces/heure)
- État machines (vert/orange/rouge)
- Qualité produite
- Alertes critiques

**Responsable Qualité :**
- Taux défauts (%)  
- Types défauts détectés
- Conformité lots
- Actions correctives

**GDS - Gestion Stocks :**
- Inventaire complet
- Mouvements (entrées/sorties)
- Recyclage dechets
- Coûts matières

**HSE - Sécurité :**
- Incidents enregistrés
- Conformité contrôles
- Actions correctives
- Historique

**Production - Pilotage :**
- KPIs globales
- Tendances production
- Rentabilité
- Benchmarking

**Hiérarchie - Direction :**
- Budget vs Réel
- Rentabilité globale
- Risques identifiés
- Décisions stratégiques

## 💾 Base de Données

- **PostgreSQL** : Données permanentes
- **Redis** : Cache temps réel et sessions
- **Schéma optimisé** pour performances
- **Indexes** sur colonnes critiques
- **Sécurité** : Chiffrage données sensibles

## 🔒 Sécurité

✅ Authentification JWT  
✅ Rôles et permissions granulaires  
✅ Audit complet des actions  
✅ Chiffrage données sensibles  
✅ Logs de sécurité  

## 📊 Rapports Automatiques

- **Journaliers** : Production, qualité, dechets
- **Hebdomadaires** : Analyses solutions, problèmes identifiés
- **Exportables** : PDF, Excel, CSV

## 🎨 Design

✨ Interface moderne et intuitive  
📱 Responsive (Desktop, Tablette, Mobile)  
🎯 UX optimisée par métier  
⚡ Performances optimales  
🌙 Mode sombre optionnel  

## 🛠️ Technologies

**Frontend :** React 18, TypeScript, Material-UI, Charts.js  
**Backend :** Node.js, Express, PostgreSQL, Redis  
**Desktop :** Electron, React  
**Infrastructure :** Docker, Docker Compose  

## 📞 Support

📧 Contactez : donmedi147-design@github.com  
📖 Docs : `/docs` du projet  
🐛 Issues : GitHub Issues  

---

**Version :** 1.0.0  
**Statut :** Production-Ready  
**Licence :** Propriétaire  

**Créé pour vous en Juin 2026** 🚀