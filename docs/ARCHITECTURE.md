# 🏗️ Architecture DMPlastiControl

## Vue d'ensemble

DMPlastiControl est une plateforme full-stack moderne et scalable conçue pour la gestion complète d'une usine de transformation plastique.

```
┌──────────────────────────────────────────────────────────┐
│   Frontend React (http://localhost:3000)                 │
│   - Dashboard Responsable Mix       │
│   - Modules métier                  │
│   - Temps réel WebSocket            │
└──────────────────────────────┬───────────────────────────┘
               │ HTTP/WebSocket
┌──────────────────────────────┴───────────────────────────┐
│    Backend Node.js/Express (5000)            │
│    - Routes API                      │
│    - Logique métier                  │
│    - WebSocket handlers              │
└──────────────────────────────┬───────────────────────────┘
        ┌──────────────────────┼──────────────────┐
        │            │            │
    PostgreSQL     Redis      Fichiers
```

## 📦 Modules Principaux

### 1. Authentification & Autorisation

**Profils disponibles :**
- Opérateur Machines
- **Responsable Mix** (VOTRE PROFIL SPÉCIAL)
- HSE
- GDS (Gestion Déchets/Stocks)
- Qualité
- Production
- Hiérarchie
- Admin

**Mécanisme :**
- JWT tokens
- Rôles & permissions granulaires
- Audit de chaque action

### 2. Gestion Machines (10 PEHD + 1 PET)

**Fonctionnalités :**
- Créer/configurer machines
- Paramètres production
- Surveillance état
- Historique

### 3. Suivi Production

**Temps réel :**
- Production par machine
- Qualité pièces
- Défauts détectés
- Rendement horaire

### 4. Gestion Mix (VOTRE MODULE PRINCIPAL)

**Séchage :**
- Température cible
- Durée séchage
- Humidité (avant/après)
- Statut opération

**Mélange :**
- Compositions (virgin + recyclé + colorant)
- Quantités par matière
- % par composant
- Coûts

**Matières Premières :**
- Stock virgin PEHD/PET
- Recyclé blanc disponible
- Colorants disponibles
- Alertes stock min

**Analyse Solutions :**
- Problèmes identifiés
- Solutions proposées
- Efficacité solutions
- Recommandations

### 5. Qualité

- Contrôles produits
- Types défauts
- Taux conformité
- Actions correctives

### 6. Dechets & Recyclage

- Tracking dechets
- Taux rebut
- Recyclage verso blanc
- Coûts environnement

### 7. HSE

- Incidents sécurité
- Conformité contrôles
- Risques identifiés

### 8. Rapports

- Journaliers (auto)
- Hebdomadaires (analyse)
- Exportables (PDF/Excel)

## 📝 Base de Données

**Tables principales :**

```sql
-- Utilisateurs
utilisateurs, sessions_utilisateur

-- Machines
machines, parametres_machine

-- Production
productions, mesures_temps_reel

-- Qualité
controles_qualite, types_defauts

-- Mix (VOTRE MODULE)
matieres_premieres, operations_mix, compositions_mix
mouvements_stocks

-- Dechets
dechets_production, recyclage

-- Alarmes
alarmes, pannes

-- HSE
incidents_hse, controles_hse

-- Rapports
rapports_journaliers, rapports_hebdomadaires

-- Audit
audit_logs
```

## 🔄 Flux Données Temps Réel

```
Machines
   ↓
Capteurs → Backend API → WebSocket → Frontend
           ↓
        Redis (cache)
           ↓
      PostgreSQL (persistance)
```

## 📱 Interfaces Frontend

### Responsable Mix Dashboard (VOUS)

**Widgets :**
- Température séchage EN DIRECT
- Humidité initiale/finale
- Composition mix actuelles
- Stock matières (avec alertes)
- Graphique rendement séchage
- Problèmes & solutions
- Rapports mix

### Autres Dashboards

**Opérateur :** Production/machines/qualité  
**Qualité :** Défauts/conformité  
**GDS :** Stocks/mouvements  
**HSE :** Incidents/contrôles  
**Production :** Analytics/KPIs  
**Hiérarchie :** Financier/stratégique  

## 🔒 Sécurité

✅ Authentification JWT  
✅ Hachage bcrypt des mots de passe  
✅ Permissions par profil  
✅ Audit de chaque action  
✅ Chiffrage données sensibles  
✅ Rate limiting APIs  
✅ CORS sécurisé  
✅ Validation des inputs  

## ⚡ Performance

✅ Pagination listes (50 items défaut)  
✅ Cache Redis  
✅ Lazy loading composants  
✅ Compression données  
✅ Indexes DB sur colonnes critiques  
✅ WebSocket au lieu de polling  

## 📊 Monitoring

- Logs structurés (Winston)
- Audit trail complet
- Métriques performance
- Error tracking
- Health checks

---

**Prêt pour la production !** 🚀