![NetLab](../assets/banner.jpg)

# Build des assets

---

## Objectif

Ce document décrit le processus de **build des assets frontend** de l’application **Morgan Lust**, depuis le développement jusqu’aux environnements de staging et de production.

---

## Stack frontend

* Frontend intégré au monolithe
* Gestion des assets (CSS, JavaScript, images)
* Outils de build modernes adaptés à un usage production

> La stack exacte est volontairement abstraite à ce stade et peut évoluer.

---

## Outil de build

* Outil de build frontend dédié (ex. Webpack, Vite, équivalent)
* Intégré au workflow de développement et de CI/CD

---

## Environnements de build

### Développement

* Build rapide
* Rechargement à chaud (si applicable)
* Assets non minifiés
* Sourcemaps activées

### Staging

* Build optimisé
* Assets minifiés
* Configuration proche de la production

### Production

* Build optimisé pour la performance
* Minification et compression
* Hashing des fichiers pour le cache

---

## Commandes de build

### Build développement

```bash
npm run dev
```

### Build staging / production

```bash
npm run build
```

> Les commandes exactes peuvent varier selon l’outil utilisé.

---

## Résultat du build

* Génération d’assets statiques
* Dossier de sortie dédié (ex. `dist/`, `build/`)
* Assets servis par l’application via le reverse-proxy

---

## Intégration CI/CD

* Le build des assets est exécuté automatiquement dans le pipeline CI
* Le déploiement est bloqué en cas d’échec du build
* Les assets sont versionnés avec l’application

---

## Bonnes pratiques

* Ne jamais modifier les assets buildés manuellement
* Nettoyer les anciens builds avant génération
* Vérifier le rendu en staging avant production
* Surveiller la taille des bundles

---

## Références

* [CI / CD](10_ci-cd.md)
* [Déploiement](11_deployment.md)
* [Architecture globale](03_architecture.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="07_configuration.md">07 - Configuration</a>
    </td>
    <td align="right">
      <a href="09_security.md">09 - Sécurité</a>
    </td>
  </tr>
</table>
