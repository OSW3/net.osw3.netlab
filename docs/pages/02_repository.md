![NetLab](../assets/banner.jpg)

# Repository

Ce document décrit l’organisation des dépôts GitHub pour le projet **Morgan Lust**, ainsi que les conventions de gestion du code, des branches et des versions.

---

## Dépôts GitHub

### Organisation

```txt
https://github.com/Morgane-Lust
```

### Repository principal

```txt
https://github.com/Morgane-Lust/com.morganelust.shop
git@github.com:Morgane-Lust/com.morganelust.shop.git
```

> Projet mono-repo pour l’ensemble de l’application full-stack.

---

## Branches principales

* `main` : version stable en production
* `staging` : pré-production pour tests fonctionnels et techniques
* `develop` : développement actif
* `feature/*` : nouvelles fonctionnalités
* `hotfix/*` : correctifs urgents

---

## Stratégie de branching

* Toutes les nouvelles fonctionnalités sont développées dans des branches `feature/*` depuis `develop`.
* Les correctifs urgents utilisent les branches `hotfix/*` depuis `main`.
* Les merges vers `staging` et `main` passent par des Pull Requests validées par au moins un reviewer.

---

## Convention de commits

* Utilisation de la convention **Conventional Commits** :

  * `feat:` nouvelle fonctionnalité
  * `fix:` correction de bug
  * `chore:` tâches diverses
  * `docs:` documentation
  * `refactor:` refactoring de code
  * `test:` ajout ou modification de tests

> Chaque commit doit être clair, concis et lié à un ticket ou issue si applicable.

---

## Politique de versions et tags

* Versioning sémantique : `vMAJOR.MINOR.PATCH`
* Tags créés uniquement sur `main` après validation des tests et revue
* Exemple : `v1.0.0`

---

## Notes

* Les PR doivent inclure des tests et passer la CI avant merge.
* Les merges vers `main` déclenchent automatiquement le déploiement en staging puis production via CI/CD.

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="01_app-access.md">01 - Accès à l'application</a>
    </td>
    <td align="right">
      <a href="03_architecture.md">03 - Architecture</a>
    </td>
  </tr>
</table>
