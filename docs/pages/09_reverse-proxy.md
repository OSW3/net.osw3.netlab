![NetLab](../assets/banner.jpg)

# Reverse proxy

Ce document décrit le rôle et la configuration du **reverse-proxy** utilisé par l’application **Morgan Lust**, ainsi que les mécanismes de sécurité associés.

---

## Outil utilisé

* **Nginx** est utilisé comme reverse-proxy principal

---

## Rôle du reverse-proxy

Le reverse-proxy assure :

* l’exposition publique de l’application
* le routage des requêtes par domaine
* la terminaison HTTPS
* la gestion des redirections
* l’application de règles de sécurité globales

---

## Routage par domaine

Les domaines exposés sont :

* **Production**

  * `morganelust.com`
  * `www.morganelust.com` → redirection vers `morganelust.com`

* **Staging**

  * `stage.morganelust.com`

Le routage est effectué au niveau Nginx selon le nom de domaine.

---

## Gestion HTTPS

* HTTPS est obligatoire sur les environnements staging et production
* Les certificats TLS sont gérés au niveau du reverse-proxy
* Renouvellement automatique des certificats

> Les détails d’implémentation sont précisés dans la configuration Nginx.

---

## Sécurité

Les règles de sécurité mises en place incluent :

* redirection HTTP → HTTPS
* limitation du taux de requêtes (rate limiting)
* restrictions d’accès aux endpoints sensibles
* isolation des services internes

> Les headers de sécurité sont détaillés dans `09_security.md`.

---

## Logs

* Logs d’accès HTTP
* Logs d’erreurs Nginx
* Centralisation et rotation des logs

Les logs sont utilisés pour :

* le diagnostic
* la surveillance
* l’analyse des incidents

---

## Bonnes pratiques

* Toute modification Nginx doit être testée en staging
* Les configurations sont versionnées
* Les accès sensibles ne doivent jamais être exposés directement

---

## Références

* [Docker & containers](05_docker.md)
* [Sécurité](09_security.md)
* [Déploiement](11_deployment.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="05_docker.md">05 - Docker</a>
    </td>
    <td align="right">
      <a href="07_configuration.md">07 - Configuration</a>
    </td>
  </tr>
</table>
