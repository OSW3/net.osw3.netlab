![NetLab](../assets/banner.jpg)

# Architecture

Ce document décrit l’architecture globale de l’application **Morgan Lust**, ses principaux composants et leurs interactions, à un niveau conceptuel.

---

## Vue d’ensemble

**Morgan Lust** est une application **full-stack monolithique**, regroupant dans un même projet :

* le frontend
* le backend applicatif
* la logique métier
* l’accès aux données

L’ensemble est déployé sous forme de services conteneurisés et exposé via un reverse-proxy.

---

## Composants principaux

### Application

* Frontend web (interface client et back-office)
* Backend applicatif (API interne, logique métier)
* Moteur de templates / rendu frontend
* Accès base de données

### Infrastructure

* Reverse-proxy (Nginx)
* Services applicatifs conteneurisés
* Base de données
* Outils CI/CD
* Monitoring et logs

---

## Schéma logique (conceptuel)

```txt
[ Client Web ]
      |
      v
[ Reverse Proxy (Nginx) ]
      |
      v
[ Application Monolithique ]
      |
      v
[ Base de Données ]
```

---

## Flux principaux

* Les requêtes HTTP(S) entrantes passent par le reverse-proxy
* Le reverse-proxy gère :

  * le routage par domaine
  * la terminaison HTTPS
  * les règles de sécurité
* L’application monolithique :

  * traite la logique métier
  * gère l’authentification
  * interagit avec la base de données

---

## Découpage logique interne

Bien que monolithique, l’application est structurée de manière modulaire :

* séparation claire frontend / backend
* découpage par domaines fonctionnels
* couches distinctes :

  * présentation
  * métier
  * infrastructure

---

## Contraintes et choix structurants

* Monolithe assumé pour :

  * simplicité de déploiement
  * cohérence métier
  * maîtrise de la complexité
* Scalabilité horizontale assurée au niveau :

  * conteneurs
  * reverse-proxy

---

## Références

* [Déploiement](docs/11_deployment.md)
* [Reverse proxy](docs/06_reverse-proxy.md)
* [Docker & containers](docs/05_docker.md)

---

## Project architecture

```txt 
fr.power365/
├─ .gitignore
├─ README.md
│
├─ docs/
│   ├── 00_introduction.md
│   ├── 01_app-access.md
│   ├── 02_repository.md
│   ├── 03_architecture.md
│   ├── 04_environment.md
│   ├── 05_docker.md
│   ├── 06_reverse-proxy.md
│   ├── 07_configuration.md
│   ├── 08_build-assets.md
│   ├── 09_security.md
│   ├── 10_ci-cd.md
│   ├── 11_deployment.md
│   ├── 12_monitoring.md
│   ├── 13_troubleshooting.md
│   ├── 14_contributing.md
│   ├── 15_conventions.md
│   ├── 16_glossary.md
│   └── 99_appendix.md
│
├─ .github/
│   └─ workflows/
│       ├─ main.yml
│       └─ stage.yml
│
├─ docker/
│   ├─ nginx/
│   │   ├─ conf.d
│   │   │   ├─ default.dev-wp.conf
│   │   │   ├─ default.dev.conf
│   │   │   ├─ default.prod.conf
│   │   │   └─ default.stage.conf
│   │   │
│   │   ├─ docker-entrypoint.sh
│   │   └─ Dockerfile
│   │
│   ├─ php/
│   │   ├─ docker-entrypoint.sh
│   │   └─ Dockerfile
│   │
│   └─ scripts/
│       ├─ dev/
│       ├─ dev-wp
│       ├─ prod
│       └─ stage
│
├─ environments/
│   ├─ dev/
│   │   ├─ .env
│   │   └─ docker-compose.yml
│   │
│   ├─ dev-wp/
│   │   ├─ .env
│   │   └─ docker-compose.yml
│   │
│   ├─ prod/
│   │   ├─ .env
│   │   └─ docker-compose.yml
│   │
│   └─ stage/
│       ├─ .env
│       └─ docker-compose.yml
│
├─ reverse-proxy/
│   └─ conf.d
│       ├─ power365.dev.conf
│       ├─ power365.prod.conf
│       └─ power365.stage.conf
│
└─ www/
    ├─ public/
    ├─ src/
    ├─ vendor/
    ├─ .env
    └─ ...
```

---

## Server architecture


```txt
/
├─ reverse-proxy/
│   │
│   ├─ reverse-proxy--stage
│   │   │
│   │   ├─ certs/
│   │   │   ├─ power365/
│   │   │   │   ├─ fullchain.pem
│   │   │   │   └─ privkey.pem
│   │   │   └─ ...
│   │   │ 
│   │   ├─ conf.d/
│   │   │   ├─ power365.conf
│   │   │   └─ ...
│   │   └─ ...
│   │
│   └─ reverse-proxy--prod
│       │
│       ├─ certs/
│       │   ├─ power365/
│       │   │   ├─ fullchain.pem
│       │   │   └─ privkey.pem
│       │   └─ ...
│       │ 
│       ├─ conf.d/
│       │   ├─ power365.conf
│       │   └─ ...
│       └─ ...
│    
└─ srv/
    └─ fr.power365/
        ├─ .gitignore
        ├─ README.md
        │
        ├─ .github/
        │   └─ workflows/
        │       ├─ ci-cd-dev.yml
        │       ├─ ci-cd-stage.yml
        │       └─ ci-cd-prod.yml
        │
        ├─ doc/
        │   ├─ 01_app-access.md
        │   ├─ 02_repository.md
        │   ├─ 03_docker.md
        │   ├─ 04_reverse-proxy.md
        │   ├─ 05_architecture.md
        │   └─ 06_ci-cd.md
        │
        ├─ docker/
        │   ├─ nginx/
        │   │   ├─ conf.d
        │   │   │   ├─ default.dev-wp.conf
        │   │   │   ├─ default.dev.conf
        │   │   │   ├─ default.prod.conf
        │   │   │   └─ default.stage.conf
        │   │   │
        │   │   ├─ scripts/
        │   │   │   ├─ dev-wp.sh
        │   │   │   ├─ dev.sh
        │   │   │   ├─ prod.sh
        │   │   │   └─ stage.sh
        │   │   │
        │   │   ├─ docker-entrypoint.sh
        │   │   └─ Dockerfile
        │   │
        │   └─ php/
        │       ├─ scripts/
        │       │   ├─ dev-wp.sh
        │       │   ├─ dev.sh
        │       │   ├─ prod.sh
        │       │   └─ stage.sh
        │       │
        │       ├─ docker-entrypoint.sh
        │       └─ Dockerfile
        │
        ├─ environments/
        │   ├─ dev/
        │   │   ├─ .env
        │   │   └─ docker-compose.yml
        │   │
        │   ├─ dev-wp/
        │   │   ├─ .env
        │   │   └─ docker-compose.yml
        │   │
        │   ├─ prod/
        │   │   ├─ .env
        │   │   └─ docker-compose.yml
        │   │
        │   └─ stage/
        │       ├─ .env
        │       └─ docker-compose.yml
        │
        ├─ reverse-proxy/
        │   └─ conf.d
        │       ├─ power365.dev.conf
        │       ├─ power365.prod.conf
        │       └─ power365.stage.conf
        │
        └─ www/
            ├─ public/
            ├─ src/
            ├─ vendor/
            ├─ .env
            └─ ...
```





---

<table width="100%">
  <tr>
    <td align="left">
      <a href="02_repository.md">02 - Repository</a>
    </td>
    <td align="right">
      <a href="04_environment.md">04 - Environnement</a>
    </td>
  </tr>
</table>
