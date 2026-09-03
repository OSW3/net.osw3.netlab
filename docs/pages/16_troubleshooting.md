![NetLab](../assets/banner.jpg)

# Dépannage

Ce document liste les **problèmes courants**, les **logs à consulter** et les **procédures de récupération** pour l’application **Morgan Lust**.

---

## Problèmes fréquents

* Erreurs HTTP 500 ou 502
* Problèmes de build frontend
* Déploiement échoué
* Accès non autorisé au back-office
* Échecs des migrations de base de données
* Problèmes de certificat TLS / HTTPS

---

## Logs à consulter

* **Application** : logs applicatifs pour erreurs métier
* **Nginx** : logs d’accès et d’erreurs
* **Docker** : logs des conteneurs (`docker compose logs`)
* **CI/CD** : logs des pipelines

---

## Commandes utiles

* Suivi des logs en temps réel :

```bash
docker compose logs -f
```

* Vérification des conteneurs :

```bash
docker compose ps
```

* Accès shell à un conteneur :

```bash
docker compose exec <service> sh
```

* Test des endpoints HTTP :

```bash
curl -I https://morganelust.com
```

---

## Procédures de recovery

* Redémarrage contrôlé des conteneurs
* Revert vers un tag stable si nécessaire
* Réexécution des migrations échouées
* Validation de la configuration environnementale
* Vérification des certificats TLS et redémarrages Nginx

---

## Bonnes pratiques

* Toujours documenter un incident
* Tester la procédure en staging avant production
* Ne jamais effectuer de correction directe sans analyse
* Surveiller les logs post-intervention

---

## Références

* [Docker & containers](05_docker.md)
* [Déploiement](11_deployment.md)
* [Monitoring & logs](12_monitoring.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="12_monitoring.md">12 - Monitoring & logs</a>
    </td>
    <td align="right">
      <a href="14_cicd.md">14 - CI/CD</a>
    </td>
  </tr>
</table>
