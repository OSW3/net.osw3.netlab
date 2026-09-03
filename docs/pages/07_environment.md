![NetLab](../assets/banner.jpg)

# Environnements

---

## Objectif

Ce document décrit les environnements utilisés par l’application **Morgan Lust**, leurs rôles respectifs et les principes de configuration associés.

---

## Environnements existants

L’application est déployée sur trois environnements distincts :

* **Développement**
* **Staging**
* **Production**

Chaque environnement répond à un objectif précis et dispose de configurations adaptées.

---

## Développement

### Objectif

* Développement local
* Tests techniques
* Expérimentation et debug

### Accès

* [http://localhost:8080](http://localhost:8080)
* [http://morganelust.local](http://morganelust.local)

### Données

* Données fictives ou de test
* Aucune donnée réelle sensible

### Configuration

* Mode debug activé
* Logs détaillés
* Accès non restreint

---

## Staging

### Objectif

* Validation fonctionnelle
* Tests d’intégration
* Préparation avant mise en production

### Accès

* [https://stage.morganelust.com](https://stage.morganelust.com)

### Données

* Données proches de la production
* Données sensibles anonymisées ou limitées

### Configuration

* Configuration similaire à la production
* Logs applicatifs et techniques activés
* Accès restreint aux équipes internes

---

## Production

### Objectif

* Exploitation réelle de la plateforme
* Accès clients finaux

### Accès

* [https://morganelust.com](https://morganelust.com)
* [https://www.morganelust.com](https://www.morganelust.com)
  *(redirection www → non-www gérée par le reverse-proxy)*

### Données

* Données réelles
* Données sensibles protégées

### Configuration

* Mode debug désactivé
* Sécurité renforcée
* Logs contrôlés

---

## Gestion des configurations

* Chaque environnement dispose de variables de configuration dédiées
* Les surcharges par environnement sont explicites
* Aucun secret n’est versionné dans le dépôt Git

> La gestion détaillée des variables et secrets est documentée dans `07_configuration.md`.

---

## Bonnes pratiques

* Ne jamais partager de secrets entre environnements
* Tester toute modification en staging avant production
* Garder une parité maximale entre staging et production
* Documenter toute différence de configuration non standard

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="03_architecture.md">03 - Architecture</a>
    </td>
    <td align="right">
      <a href="05_docker.md">05 - Docker</a>
    </td>
  </tr>
</table>
