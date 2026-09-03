![NetLab](../assets/banner.jpg)

# Introduction

**NetLab** est l’environnement de recherche, de validation et d’expérimentation utilisé pour les développements de l’écosystème OSW3.

La plateforme constitue un laboratoire technique destiné à qualifier des composants, des dépendances, des architectures et des configurations avant leur intégration dans des applications métier.

NetLab permet d'effectuer des expérimentations dans un environnement isolé et reproductible, afin de réduire les risques techniques liés à l'introduction de nouvelles solutions au sein des différents projets de l'écosystème.

Le projet est principalement utilisé pour :

* l’intégration et la validation de bundles Symfony ;
* l’évaluation de bibliothèques et composants tiers ;
* les tests A/B techniques ;
* les prototypes et preuves de concept (PoC) ;
* les essais d’architecture applicative ;
* la validation des environnements Docker ;
* les tests de déploiement et d’initialisation ;
* les contrôles de compatibilité entre composants ;
* les expérimentations liées aux performances et à la maintenabilité.

Aucune fonctionnalité présente dans NetLab n'est considérée comme stable ni destinée à un usage direct en production.

---

## Problème métier

L'intégration de nouvelles dépendances, bibliothèques ou architectures au sein d'une application métier peut introduire des régressions, des incompatibilités ou des risques techniques difficiles à anticiper.

Sans environnement de validation dédié, les expérimentations sont souvent réalisées directement dans les projets applicatifs, ce qui augmente les coûts de maintenance, complique les phases de test et réduit la maîtrise des évolutions techniques.

NetLab répond à cette problématique en fournissant une plateforme centralisée permettant d'évaluer, comparer, documenter et qualifier les solutions techniques avant leur adoption dans des applications réelles.

---

## Objectifs

### Objectifs métier

* fournir un environnement commun d’expérimentation pour l’écosystème OSW3 ;
* centraliser la validation des composants avant leur intégration dans les applications métier ;
* faciliter la réalisation de prototypes et de preuves de concept ;
* capitaliser les résultats des expérimentations techniques ;
* réduire les risques liés à l’introduction de nouvelles dépendances ou configurations ;
* améliorer la qualité et la fiabilité des projets de l’écosystème.

### Objectifs techniques

* tester l’intégration de bundles Symfony ;
* évaluer des bibliothèques et composants tiers ;
* comparer plusieurs solutions techniques répondant à un même besoin ;
* valider les architectures applicatives envisagées ;
* vérifier le fonctionnement des images et conteneurs Docker ;
* tester les scripts d’initialisation des environnements ;
* valider les configurations du serveur, du proxy, du builder et de la base de données ;
* vérifier la compatibilité entre les différents composants ;
* mesurer les impacts techniques et les performances des solutions testées ;
* reproduire les expérimentations dans un environnement isolé et maîtrisé.

---

## Périmètre de la documentation

Cette documentation décrit l’ensemble des éléments techniques nécessaires à la compréhension, à l’installation, à l’administration et à l’évolution de NetLab.

Elle couvre notamment :

* l’architecture générale du projet ;
* l’organisation du code source ;
* les composants Symfony utilisés ;
* les environnements Docker ;
* le reverse proxy ;
* les mécanismes de configuration ;
* la gestion de la base de données ;
* la compilation des assets frontend ;
* les procédures de déploiement ;
* les bonnes pratiques et conventions du projet ;
* les procédures de diagnostic et de dépannage.

Cette documentation ne constitue pas une documentation d’exploitation d’une application métier et ne décrit pas de fonctionnalités destinées à des utilisateurs finaux.

---

## Public cible

Cette documentation s’adresse principalement à :

* Développeurs
* Architectes logiciels
* DevOps

Niveau attendu : **intermédiaire à avancé**

---

## Liens utiles

* Environnement local : [http://netlab.local](http://netlab.local)
* Environnement de staging : [https://netlab.osw3.net](https://netlab.osw3.net)
* Organisation GitHub : [https://github.com/OSW3](https://github.com/OSW3)
* Dépôt principal : [https://github.com/OSW3/net.osw3.netlab](https://github.com/OSW3/net.osw3.netlab)
* Dépôt d'installation : [https://github.com/OSW3/net.osw3.netlab.git](https://github.com/OSW3/net.osw3.netlab.git)

---

<table width="100%">
  <tr>
    <td align="right">
      <a href="01_app-access.md">01 - Accès à l'application</a>
    </td>
  </tr>
</table>