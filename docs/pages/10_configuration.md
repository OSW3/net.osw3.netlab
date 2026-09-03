![NetLab](../assets/banner.jpg)

# Configuration applicative

Ce document décrit la gestion de la configuration de l’application **Morgan Lust**, incluant les variables d’environnement, les fichiers de configuration et la gestion des secrets.

---

## Principes généraux

* La configuration est **externalisée** du code
* Les paramètres varient selon l’environnement
* Les secrets ne sont **jamais versionnés**
* Les valeurs sensibles sont injectées à l’exécution

---

## Emplacement de la configuration

La configuration applicative est définie via :

* variables d’environnement
* fichiers de configuration dédiés
* surcharges par environnement

> Le mécanisme exact dépend de l’environnement d’exécution (Docker, CI/CD).

---

## Variables d’environnement

### Variables obligatoires (exemples)

```txt
APP_ENV
APP_DEBUG
APP_SECRET
DATABASE_URL
```

> Les noms exacts et la liste exhaustive peuvent évoluer selon l’application.

---

## Surcharges par environnement

* **Développement**

  * debug activé
  * logs verbeux
* **Staging**

  * configuration proche de la production
  * accès restreints
* **Production**

  * debug désactivé
  * sécurité renforcée

Chaque environnement dispose de son propre jeu de variables.

---

## Gestion des secrets

* Secrets stockés hors du dépôt Git
* Injection via :

  * variables d’environnement
  * outils CI/CD
  * mécanismes sécurisés de l’infrastructure

Exemples de secrets :

* clés API
* identifiants base de données
* secrets d’authentification

---

## Fichiers sensibles

* Fichiers `.env` **non versionnés**
* Exemples fournis via `.env.example`
* Accès restreint aux fichiers de configuration en production

---

## Bonnes pratiques

* Ne jamais commiter de secrets
* Utiliser des valeurs distinctes par environnement
* Documenter toute nouvelle variable
* Vérifier la configuration avant chaque déploiement

---

## Références

* [Environnements](04_environment.md)
* [Sécurité](09_security.md)
* [CI / CD](10_ci-cd.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="06_reverse-proxy.md">06 - Reverse Proxy</a>
    </td>
    <td align="right">
      <a href="08_build-assets.md">08 - Build des assets</a>
    </td>
  </tr>
</table>
