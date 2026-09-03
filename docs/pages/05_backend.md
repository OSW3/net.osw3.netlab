![NetLab](../assets/banner.jpg)

# Backend

Ce document décrit la partie **backend** de l’application **Morgan Lust**, incluant architecture, services, endpoints et bonnes pratiques.

---

## Stack technique

* Langage / Framework : à confirmer (ex. PHP Symfony, Node.js)
* Architecture : monolithe full-stack
* Dossier principal du code backend : à préciser
* Gestion des dépendances via composer / npm / autre

---

## Services et API

* Endpoints principaux exposés aux clients et frontend
* Gestion des comptes utilisateurs
* Gestion du catalogue produits et commandes
* Back-office : administration des contenus et produits
* Authentification et autorisation gérées côté serveur

---

## Logs et erreurs

* Logs applicatifs et erreurs centralisés
* Monitoring via dashboards et alertes
* Aucune donnée sensible dans les logs

---

## Tests backend

* Tests unitaires et d’intégration
* Exécution automatique dans CI/CD
* Validation obligatoire avant merge ou déploiement

---

## Bonnes pratiques

* Séparation claire des responsabilités
* Respect des conventions de code backend
* Versionner uniquement les fichiers nécessaires
* Revue et tests avant toute fusion

---

## Références

* [Dépôt et gestion du code](02_repository.md)
* [CI / CD](10_ci-cd.md)
* [Sécurité](09_security.md)
