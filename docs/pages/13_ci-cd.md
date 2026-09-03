![NetLab](../assets/banner.jpg)

# CI / CD

Ce document décrit la chaîne d’**intégration continue et de déploiement continu (CI/CD)** du projet **Morgan Lust**, depuis le commit jusqu’au déploiement.

---

## Outil CI/CD

* Plateforme CI/CD basée sur **GitHub**
* Pipelines déclenchés par événements Git

> Les workflows sont versionnés dans le dépôt.

---

## Déclencheurs

Les pipelines CI/CD sont déclenchés par :

* push sur les branches principales
* ouverture ou mise à jour de Pull Requests
* création de tags de version

---

## Pipeline d’intégration continue (CI)

### Étapes principales

* installation des dépendances
* analyse statique du code
* exécution des tests
* build de l’application et des assets

### Règles

* toute PR doit passer la CI
* aucun merge autorisé en cas d’échec
* résultats visibles dans GitHub

---

## Pipeline de déploiement continu (CD)

### Environnements ciblés

* **Staging**
* **Production**

### Processus

* déploiement automatique vers staging après validation
* déploiement vers production déclenché après validation explicite
* utilisation des artefacts générés par la CI

---

## Versioning et releases

* Versioning sémantique : `vMAJOR.MINOR.PATCH`
* Les tags déclenchent les pipelines de release
* Chaque release correspond à une version déployable

---

## Rollback

* Possibilité de revenir à une version précédente
* Rollback basé sur les tags Git
* Procédure documentée dans `11_deployment.md`

---

## Bonnes pratiques

* Pipelines reproductibles
* Temps d’exécution maîtrisés
* Logs détaillés et exploitables
* Secrets injectés via la plateforme CI/CD

---

## Références

* [Déploiement](11_deployment.md)
* [Docker & containers](05_docker.md)
* [Configuration applicative](07_configuration.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="09_security.md">09 - Sécurité</a>
    </td>
    <td align="right">
      <a href="11_backend.md">11 - Backend</a>
    </td>
  </tr>
</table>
