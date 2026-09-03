![NetLab](../assets/banner.jpg)

# Conventions

Ce document centralise les **conventions et standards techniques** à respecter dans le projet **Morgan Lust**, pour assurer cohérence et qualité du code.

---

## Conventions de code

* Respect des standards du langage utilisé
* Indentation et formatage uniformes
* Commentaires clairs et concis
* Séparation claire des responsabilités par module / composant

---

## Nommage

* Variables et fonctions en **camelCase**
* Classes et composants en **PascalCase**
* Fichiers et dossiers en **kebab-case**
* Branches Git : `feature/*`, `hotfix/*`, `develop`, `staging`, `main`

---

## Commits

* Utilisation de la convention **Conventional Commits** :

  * `feat:` nouvelle fonctionnalité
  * `fix:` correction de bug
  * `chore:` tâches diverses
  * `docs:` documentation
  * `refactor:` refactoring
  * `test:` ajout ou modification de tests

* Commits clairs, concis et liés à un ticket ou issue

---

## Versioning

* Versioning sémantique : `vMAJOR.MINOR.PATCH`
* Tags créés uniquement sur `main` après validation des tests
* Chaque tag correspond à un artefact déployable

---

## Bonnes pratiques

* Revue de code obligatoire avant merge
* Tests automatiques exécutés avant tout merge
* Documentation des changements majeurs
* Respect des conventions de sécurité

---

## Références

* [Dépôt et gestion du code](02_repository.md)
* [CI / CD](10_ci-cd.md)
* [Contribution](14_contributing.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="14_cicd.md">14 - CI/CD</a>
    </td>
    <td align="right">
      <a href="16_glossary.md">16 - Glossaire</a>
    </td>
  </tr>
</table>
