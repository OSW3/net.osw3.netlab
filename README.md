![Morgan Lust](docs/assets/banner.jpg)

---

## Description

**Morgan Lust** est une application full-stack monolithique dédiée à la vente en ligne de produits pour adultes, combinée à un espace éditorial axé sur l’éducation, le bien-être sexuel et l’intimité.
La plateforme vise à proposer une expérience fiable, sécurisée et maîtrisée, tant sur le plan métier que technique.

---

## Table des matières

* [Introduction](docs/00_introduction.md)
* [Accès à l’application](docs/01_app-access.md)
* [Dépôt et gestion du code](docs/02_repository.md)
* [Architecture globale](docs/03_architecture.md)
* [Frontend](docs/04_frontend.md)
* [Backend](docs/05_backend.md)
* [Database](docs/06_database.md)
* [Environnements](docs/07_environment.md)
* [Docker & containers](docs/08_docker.md)
* [Reverse proxy](docs/09_reverse-proxy.md)
* [Configuration applicative](docs/10_configuration.md)
* [Build des assets](docs/11_build-assets.md)
* [Sécurité](docs/12_security.md)
* [CI / CD](docs/13_ci-cd.md)
* [Déploiement](docs/14_deployment.md)
* [Monitoring & logs](docs/15_monitoring.md)
* [Dépannage](docs/16_troubleshooting.md)
* [Contribution](docs/17_contributing.md)
* [Conventions](docs/18_conventions.md)
* [Glossaire](docs/19_glossary.md)
* [Annexes](docs/99_appendix.md)

---

## Objectifs

### Objectifs métier

* Vente en ligne de produits dédiés au plaisir et à l’intimité
* Mise à disposition de contenus éducatifs fiables et pédagogiques
* Autonomie éditoriale et commerciale

### Objectifs techniques

* Scalabilité
* Sécurité
* Maintenabilité
* Intégration et déploiement continus (CI/CD)

---

## Périmètre fonctionnel (haut niveau)

* Catalogue produits
* Panier et paiement
* Comptes clients
* Liste de souhaits
* Blog / contenus éditoriaux
* Back-office d’administration

---

## Public cible

* Développeurs
* DevOps

Niveau attendu : **intermédiaire à avancé**

---

## Accès à l’application

```txt
DÉVELOPPEMENT
- http://localhost:8080
- http://morganelust.local

STAGING
- https://stage.morganelust.com

PRODUCTION
- https://morganelust.com
- https://www.morganelust.com
```

> Redirection www → non-www gérée par le reverse-proxy (Nginx).

---

## Dépôts GitHub

```txt
Organisation
https://github.com/Morgane-Lust

Repository principal
https://github.com/Morgane-Lust/com.morganelust.shop

Accès SSH
git@github.com:Morgane-Lust/com.morganelust.shop.git
```

---

## Hors périmètre

* SEO et marketing
* Logistique et transport
* Support client
* Conformité légale (RGPD, etc.)
  *(peut faire l’objet d’une documentation dédiée)*












