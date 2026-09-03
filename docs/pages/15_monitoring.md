![NetLab](../assets/banner.jpg)

# Monitoring & logs

Ce document décrit les outils et pratiques de **monitoring et gestion des logs** pour l’application **Morgan Lust**, afin d’assurer la disponibilité et la stabilité des services.

---

## Outils utilisés

* Surveillance des services et conteneurs via Docker / reverse-proxy
* Système de logs centralisé
* Dashboards pour visualisation des métriques
* Alertes automatisées sur incidents critiques

---

## Métriques suivies

* Disponibilité des services
* Temps de réponse
* Utilisation CPU / mémoire des conteneurs
* Erreurs applicatives et HTTP
* Nombre de requêtes et charge réseau

---

## Logs

### Types de logs

* Logs applicatifs
* Logs Nginx (reverse-proxy)
* Logs système (Docker, OS)

### Gestion

* Centralisation
* Rotation régulière
* Archivage contrôlé
* Accès restreint selon le rôle

---

## Alertes

* Alertes configurées pour :

  * indisponibilité de service
  * erreurs critiques
  * seuils de performance dépassés
* Notifications envoyées aux équipes DevOps

---

## Accès aux dashboards

* Dashboards accessibles aux équipes techniques
* Accès sécurisé
* Visualisation en temps réel et historiques

---

## Bonnes pratiques

* Vérifier régulièrement l’intégrité des logs
* Surveiller les alertes et incidents
* Documenter toute intervention corrective
* Assurer la cohérence entre staging et production

---

## Références

* [Déploiement](docs/11_deployment.md)
* [Reverse proxy](docs/06_reverse-proxy.md)
* [Sécurité](docs/09_security.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="11_backend.md">11 - Backend</a>
    </td>
    <td align="right">
      <a href="13_troubleshooting.md">13 - Dépannage</a>
    </td>
  </tr>
</table>
