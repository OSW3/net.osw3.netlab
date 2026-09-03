![NetLab](../assets/banner.jpg)

# Database

Ce document décrit la **base de données** du projet **Morgan Lust**, incluant schéma, migrations, backups et bonnes pratiques.

---

## Type de base

* SGBD : à confirmer (ex. MySQL, PostgreSQL)
* Version : à préciser
* Accès séparés par environnement (dev / staging / prod)

---

## Schéma et structure

* Tables principales :

  * `users` : comptes clients et administrateurs
  * `products` : catalogue produits
  * `orders` : commandes
  * `wishlists` : listes de souhaits
  * `blog_posts` : articles éditoriaux
* Relations et index à préciser
* Scripts de migration versionnés

---

## Données de test

* Fichiers seed pour dev et staging
* Données fictives pour tests fonctionnels
* Respect de la confidentialité (pas de données réelles)

---

## Backup et restauration

* Backups automatiques ou manuels
* Stratégie par environnement
* Tests de restauration réguliers

---

## Sécurité et accès

* Utilisateurs DB distincts par rôle
* Accès limité aux services et admins
* Chiffrement des informations sensibles si applicable

---

## Bonnes pratiques

* Versionner uniquement les scripts nécessaires
* Appliquer les migrations via CI/CD
* Ne jamais stocker de secrets en clair
* Surveiller la performance et l’intégrité des données

---

## Références

* [Configuration](07_configuration.md)
* [Déploiement](11_deployment.md)
* [Monitoring](12_monitoring.md)
