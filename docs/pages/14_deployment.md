![NetLab](../assets/banner.jpg)

# Déploiement

Ce document décrit le processus de **déploiement** de l’application **Morgan Lust** sur les différents environnements, ainsi que les vérifications associées.

---

## Mode de déploiement

* Déploiement **automatisé** via la chaîne CI/CD
* Déploiements distincts par environnement
* Utilisation d’images et d’artefacts validés par la CI

---

## Déploiement par environnement

### Staging

* Déploiement automatique après validation de la CI
* Objectif :

  * validation fonctionnelle
  * tests d’intégration
  * vérification des performances

---

### Production

* Déploiement déclenché après validation explicite
* Utilisation d’une version taggée
* Accès clients finaux

---

## Étapes de déploiement

1. Validation de la CI
2. Construction des images / artefacts
3. Injection des variables d’environnement
4. Déploiement des conteneurs
5. Vérification de la disponibilité
6. Surveillance post-déploiement

---

## Zero-downtime

* Objectif : limiter l’indisponibilité au minimum
* Redémarrage contrôlé des services
* Gestion du trafic via le reverse-proxy

> La stratégie exacte dépend de l’infrastructure sous-jacente.

---

## Migrations de base de données

* Exécutées lors du déploiement
* Scripts versionnés
* Exécution contrôlée pour éviter toute perte de données

---

## Vérifications post-déploiement

* Accessibilité de l’application
* Vérification des logs
* Validation des fonctionnalités critiques
* Surveillance des métriques clés

---

## Rollback

* Retour possible vers une version précédente
* Basé sur les tags Git
* Procédure rapide en cas d’incident critique

---

## Bonnes pratiques

* Toujours déployer en staging avant production
* Ne jamais déployer sans version taggée
* Documenter toute intervention manuelle
* Surveiller l’application après chaque déploiement

---

## Références

* [CI / CD](10_ci-cd.md)
* [Monitoring & logs](12_monitoring.md)
* [Docker & containers](05_docker.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="10_frontend.md">10 - Frontend</a>
    </td>
    <td align="right">
      <a href="12_monitoring.md">12 - Monitoring & logs</a>
    </td>
  </tr>
</table>
