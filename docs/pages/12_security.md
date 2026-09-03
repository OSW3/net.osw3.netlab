![NetLab](../assets/banner.jpg)

# Sécurité

Ce document décrit les mesures de **sécurité applicative et infrastructure** mises en place pour le projet **Morgan Lust**, ainsi que les bonnes pratiques à respecter.

---

## Sécurité applicative

### Authentification

* Authentification requise pour :
  * comptes clients
  * back-office d’administration
* Gestion des sessions sécurisée
* Mots de passe stockés de manière chiffrée

---

### Autorisation

* Séparation claire des rôles :
  * utilisateurs
  * administrateurs
* Accès restreint aux fonctionnalités sensibles
* Vérification systématique des droits côté serveur

---

## Sécurité des communications

* HTTPS obligatoire en staging et production
* Terminaison TLS au niveau du reverse-proxy
* Redirection automatique HTTP → HTTPS

---

## Headers de sécurité

Les headers suivants sont appliqués (au minimum) :

* `Strict-Transport-Security`
* `X-Content-Type-Options`
* `X-Frame-Options`
* `Referrer-Policy`
* `Content-Security-Policy` (si applicable)

> Les détails exacts sont définis dans la configuration Nginx.

---

## Gestion des secrets

* Secrets non versionnés
* Injection via variables d’environnement
* Accès limité aux seuls services concernés

Exemples :

* clés API
* secrets applicatifs
* identifiants base de données

---

## Sécurité infrastructure

* Isolation des services via Docker
* Accès externe uniquement via le reverse-proxy
* Limitation du taux de requêtes (rate limiting)
* Logs d’accès et d’erreurs surveillés

---

## Logs sensibles

* Aucun secret ne doit apparaître dans les logs
* Masquage des données sensibles
* Accès restreint aux logs de production

---

## Bonnes pratiques

* Principe du moindre privilège
* Rotation régulière des secrets
* Revue de sécurité avant chaque mise en production
* Mise à jour régulière des dépendances

---

## Références

* [Reverse proxy](06_reverse-proxy.md)
* [Configuration applicative](07_configuration.md)
* [Déploiement](11_deployment.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="08_build-assets.md">08 - Build des assets</a>
    </td>
    <td align="right">
      <a href="10_frontend.md">10 - Frontend</a>
    </td>
  </tr>
</table>

