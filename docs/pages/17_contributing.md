![NetLab](../assets/banner.jpg)

# Contribution

---

## Objectif

Ce document décrit **comment contribuer** au projet **Morgan Lust**, en respectant les workflows, standards et bonnes pratiques établis.

---

## Qui peut contribuer

* Développeurs internes
* Équipes DevOps
* Toute personne autorisée par l’organisation

> Les contributions externes sont soumises à validation préalable.

---

## Workflow

1. Créer une branche `feature/*` ou `hotfix/*` depuis `develop` ou `main`
2. Développer et tester localement
3. Ouvrir une Pull Request sur la branche cible (`develop` ou `main`)
4. CI/CD automatique exécutée
5. Revue par au moins un reviewer
6. Merge autorisé uniquement après validation

---

## Tests requis

* Tests unitaires
* Tests d’intégration
* Tests front-end (si applicable)
* Vérification du build des assets

> Les tests doivent réussir avant toute fusion.

---

## Standards de contribution

* Respect des conventions de commits (Conventional Commits)
* Documentation des changements majeurs
* Clarté et concision dans les PR
* Respect des bonnes pratiques de sécurité

---

## Bonnes pratiques

* Travailler sur des branches isolées
* Synchroniser régulièrement avec la branche de base
* Ne jamais committer de secrets
* Documenter les changements critiques

---

## Références

* [Dépôt et gestion du code](02_repository.md)
* [Conventions](15_conventions.md)
* [CI / CD](10_ci-cd.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="13_troubleshooting.md">13 - Dépannage</a>
    </td>
    <td align="right">
      <a href="15_conventions.md">15 - Conventions</a>
    </td>
  </tr>
</table>
