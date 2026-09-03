![NetLab](../assets/banner.jpg)

# Accès à l’application

Cette section décrit les différents environnements disponibles pour NetLab ainsi que les modalités d'accès associées.

NetLab étant un laboratoire technique, l'accès aux environnements peut évoluer en fonction des expérimentations, des besoins de validation ou des contraintes de sécurité.

---
## Environnements et URLs

### Développement

Environnement destiné au développement local, aux expérimentations et à la validation des composants en cours d'intégration.

**URL :**

* [http://netlab.local](http://netlab.local)

**Caractéristiques :**

* environnement local exécuté via Docker ;
* accès réservé au poste du développeur ;
* données de test uniquement ;
* redémarrage et réinitialisation fréquents possibles.

---

### Staging

Environnement de validation technique utilisé avant l'intégration définitive des évolutions dans les projets métier.

**URL :**

* [https://netlab.osw3.net](https://netlab.osw3.net)

**Caractéristiques :**

* environnement partagé ;
* proche de la configuration cible ;
* utilisé pour les démonstrations et validations ;
* accès protégé.

**Authentification :**

* Basic Auth obligatoire ;
* identifiants communiqués aux contributeurs autorisés.

---

### Production

NetLab n'est pas destiné à être exploité comme une application métier en production.

Aucun environnement de production n'est prévu pour ce projet.

Les composants validés dans NetLab ont vocation à être intégrés ultérieurement dans leurs applications cibles respectives.

---

## Authentification

### Frontend

NetLab ne propose pas de gestion des comptes utilisateurs destinée à un public métier.

Les interfaces exposées ont principalement pour objectif de tester ou démontrer un composant en cours de validation.

Les mécanismes d'authentification dépendent donc des expérimentations réalisées et peuvent varier au cours du temps.

### Administration

L'accès aux fonctionnalités d'administration ou de diagnostic est réservé aux contributeurs techniques du projet.

Selon les besoins des expérimentations, plusieurs mécanismes peuvent être utilisés :

* authentification Symfony ;
* Basic Auth Nginx ;
* accès restreint par environnement ;
* accès limité au réseau local ou à un VPN.

---

## Comptes de test

Les comptes de test utilisés dans NetLab sont destinés exclusivement aux validations techniques.

Les identifiants peuvent être :

* générés automatiquement lors de l'initialisation de l'environnement ;
* documentés dans les expérimentations concernées ;
* créés manuellement pour des besoins spécifiques.

Aucune donnée réelle ou sensible ne doit être utilisée dans les environnements NetLab.

---

## Restrictions d’accès

Les règles suivantes doivent être respectées :

* aucune donnée métier réelle ne doit être importée dans NetLab ;
* aucune donnée personnelle sensible ne doit être stockée ;
* les expérimentations ne doivent pas être exposées publiquement sans validation préalable ;
* les accès doivent être limités aux personnes participant aux travaux de développement ou de validation ;
* les composants non qualifiés ne doivent pas être déployés directement dans une application métier.

---

## Notes

NetLab est un environnement de recherche et développement.

Par conséquent :

* certaines fonctionnalités peuvent être incomplètes ;
* certains composants peuvent être temporairement désactivés ;
* les données de test peuvent être supprimées sans préavis ;
* les configurations peuvent évoluer fréquemment afin de répondre aux besoins des expérimentations en cours.

Ces comportements sont normaux et font partie intégrante du cycle de validation technique du projet.

---

<table width="100%" style="width:100% !important;">
  <tr style="border:0 !important">
    <td align="left" style="border:0 !important">
      <a href="00_introduction.md">00 - Introduction</a>
    </td>
    <td align="right" style="border:0 !important">
      <a href="02_repository.md">02 - Repository</a>
    </td>
  </tr>
</table>
