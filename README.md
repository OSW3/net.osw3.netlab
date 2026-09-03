![NetLab](docs/assets/banner.jpg)

# NetLab

**NetLab** est l’environnement de recherche, de validation et d’expérimentation utilisé pour les développements de l’écosystème OSW3.

La plateforme sert de laboratoire technique permettant de tester, intégrer et qualifier de nouveaux composants avant leur déploiement dans des applications métier.

NetLab est utilisé notamment pour :

- l'intégration de bundles Symfony ;
- la validation de bibliothèques tierces ;
- les tests A/B techniques ;
- les prototypes et preuves de concept (PoC) ;
- les expérimentations d'architecture ;
- la validation des conteneurs Docker ;
- les essais de configuration et de déploiement ;
- les tests de performance et de compatibilité.

Aucune fonctionnalité présente dans NetLab n'est considérée comme stable ou destinée directement à la production.

---

## Démarrage rapide

```bash
git clone git@github.com:OSW3/net.osw3.netlab.git
cd net.osw3.netlab
 
docker compose \
  --env-file .env \
  -f docker/environments/compose.yml \
  -f docker/environments/compose.dev.yml \
  up -d --build
```
---

## Stack technique

* PHP 8.4
* Symfony 8
* Node.js
* Webpack Encore
* MariaDB
* Nginx
* Docker
* Docker Compose

---

## Architecture

**NetLab** repose sur une architecture conteneurisée dont les services sont nommés selon leur rôle fonctionnel.

```txt
Client
  │
  ▼
Reverse proxy
  │
  ▼
NetLab
  │
  ├── proxy
  ├── server
  ├── builder
  └── database
```

### Server

Le service server exécute l’application Symfony à partir d’une image PHP-FPM.

Il assure notamment :

* l’exécution du backend Symfony ;
* l’installation des dépendances Composer ;
* l’installation et la configuration des bundles testés ;
* l’exécution des scripts d’initialisation ;
* l’exposition de l’application au proxy.

### Proxy

Le service proxy utilise Nginx pour recevoir les requêtes HTTP et les transmettre au service applicatif.

Le reverse proxy global expose le domaine local de NetLab et achemine les requêtes vers le proxy du projet.

### Builder

Le service builder utilise Node.js pour installer les dépendances frontend et compiler les ressources JavaScript et SCSS avec Webpack Encore.

### Database

Le service database fournit la base de données MariaDB utilisée par l’application et les composants en cours de validation.

### Environnements

La configuration Docker est répartie entre une configuration commune et des fichiers propres à chaque environnement.

```txt
docker/
├── containers/
│   ├── builder/
│   ├── database/
│   ├── proxy/
│   └── server/
└── environments/
    ├── compose.yml
    ├── compose.dev.yml
    ├── compose.staging.yml
    └── compose.production.yml
```

---

## Documentation

* [Introduction](docs/pages/00_introduction.md)
* [Accès à l’application](docs/pages/01_app-access.md)
* [Dépôt et gestion du code](docs/pages/02_repository.md)
* [Architecture globale](docs/pages/03_architecture.md)
* [Frontend](docs/pages/04_frontend.md)
* [Backend](docs/pages/05_backend.md)
* [Database](docs/pages/06_database.md)
* [Environnements](docs/pages/07_environment.md)
* [Docker & containers](docs/pages/08_docker.md)
* [Reverse proxy](docs/pages/09_reverse-proxy.md)
* [Configuration applicative](docs/pages/10_configuration.md)
* [Build des assets](docs/pages/11_build-assets.md)
* [Sécurité](docs/pages/12_security.md)
* [CI / CD](docs/pages/13_ci-cd.md)
* [Déploiement](docs/pages/14_deployment.md)
* [Monitoring & logs](docs/pages/15_monitoring.md)
* [Dépannage](docs/pages/16_troubleshooting.md)
* [Contribution](docs/pages/17_contributing.md)
* [Conventions](docs/pages/18_conventions.md)
* [Glossaire](docs/pages/19_glossary.md)
* [Annexes](docs/pages/99_appendix.md)

---

## Accès

### Développement

* [http://netlab.local](http://netlab.local)

### Staging

* [https://netlab.osw3.net](https://netlab.osw3.net)

### Production

*NetLab n’est pas destiné à être exposé comme une application de production*

---

## GitHub repository

### Organization

* [https://github.com/OSW3](https://github.com/OSW3)

### Main repository

* [https://github.com/OSW3/net.osw3.netlab](https://github.com/OSW3/net.osw3.netlab)
* [https://github.com/OSW3/net.osw3.netlab.git](https://github.com/OSW3/net.osw3.netlab.git)

### SSH repository

* `git@github.com:OSW3/net.osw3.netlab.git`

---

## Objectifs

### Objectifs métier
* fournir un environnement commun d’expérimentation pour l’écosystème OSW3 ;
* centraliser la validation des composants avant leur intégration dans les applications métier ;
* faciliter la réalisation de prototypes et de preuves de concept ;
* capitaliser les résultats des expérimentations techniques ;
* réduire les risques liés à l’introduction de nouvelles dépendances ou configurations.

### Objectifs techniques
* tester l’intégration de bundles Symfony ;
* tester des bibliothèques et composants tiers ;
* comparer plusieurs solutions techniques ;
* valider les architectures applicatives envisagées ;
* vérifier le fonctionnement des images et conteneurs Docker ;
* tester les scripts d’initialisation des environnements ;
* valider les configurations du serveur, du proxy, du builder et de la base de données ;
* vérifier la compatibilité entre les composants ;
* mesurer les conséquences techniques et les performances des solutions testées ;
* reproduire les expérimentations dans un environnement isolé.

---

## Hors périmetre

* hébergement d’applications métier en production ;
* fourniture d’un service public ou commercial ;
* garantie de stabilité des fonctionnalités testées ;
* maintien d’une compatibilité ascendante entre les expérimentations ;
* stockage de données métier réelles ;
* utilisation de données personnelles ou sensibles ;
* support fonctionnel destiné à des utilisateurs finaux ;
* déploiement direct en production de composants non qualifiés ;
* remplacement des procédures de validation propres aux applications métier.
