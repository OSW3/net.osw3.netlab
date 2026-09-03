![NetLab](../assets/banner.jpg)

# Frontend

Ce document décrit la partie **frontend** de l’application **Morgan Lust**, incluant technologies, organisation des composants, build et bonnes pratiques.

---

## Stack technique

* Framework / librairie : à préciser (ex. Angular, React, Vue)
* Gestion des styles : CSS / SCSS / Tailwind (à confirmer)
* Bundler / outil de build : Webpack / Vite / autre
* Version des dépendances principales

---

## Organisation des fichiers

* Dossier `src/` ou équivalent
* Composants et modules séparés par fonctionnalité
* Assets (images, CSS, JS) versionnés et organisés
* Dossier `tests/` pour tests unitaires et E2E

---

## Process de build

* Build développement :

```bash
npm run dev
```

* Build staging / production :

```bash
npm run build
```

* Assets générés dans `dist/` ou `build/`
* Sourcemaps activés en dev, minification en prod

---

## Tests

* Tests unitaires : framework à préciser
* Tests E2E : framework à préciser
* Intégrés au pipeline CI/CD

---

## Bonnes pratiques

* Composants réutilisables et modulaires
* Respect des conventions de code frontend
* Ne jamais modifier les fichiers buildés manuellement
* Vérifier le rendu en staging avant prod

---

## Références

* [Build des assets](08_build-assets.md)
* [Conventions](15_conventions.md)
* [CI / CD](10_ci-cd.md)
