![NetLab](../assets/banner.jpg)

# Docker & containers

Ce document décrit l’utilisation de **Docker** pour le projet **Morgan Lust**, aussi bien en développement que pour les environnements de staging et de production.

---

## Rôle de Docker

Docker est utilisé pour :

* garantir la parité entre les environnements
* faciliter le développement local
* standardiser les déploiements
* isoler les services applicatifs

---

## Environnements concernés

* **Développement** : usage intensif pour le développement local
* **Staging** : déploiement conteneurisé proche de la production
* **Production** : déploiement conteneurisé supervisé

---

## Services conteneurisés

Les principaux services conteneurisés sont :

* Application monolithique (frontend + backend)
* Reverse-proxy (Nginx)
* Base de données
* Services annexes (si nécessaires)

> Le détail du reverse-proxy est documenté dans `06_reverse-proxy.md`.

---

## Docker Compose

### Présence

* Utilisation de `docker-compose` pour l’orchestration locale et staging

### Rôle

* Définition des services
* Réseaux internes
* Volumes persistants
* Variables d’environnement

---

## Volumes

* Volumes dédiés pour :

  * données applicatives
  * base de données
  * assets persistants
* Les volumes sont isolés par environnement

---

## Réseaux

* Réseau Docker interne pour la communication inter-services
* Aucun service interne exposé directement à l’extérieur
* Accès public uniquement via le reverse-proxy

---

## Commandes usuelles

### Démarrage

```bash
docker compose up -d
```

### Arrêt

```bash
docker compose down
```

### Reconstruction des images

```bash
docker compose build
```

### Logs

```bash
docker compose logs -f
```

### Accès à un conteneur

```bash
docker compose exec <service> sh
```

---

## Bonnes pratiques

* Rebuild systématique après modification des dépendances
* Ne jamais stocker de secrets dans les images
* Versionner uniquement les fichiers nécessaires
* Nettoyer régulièrement les images et volumes obsolètes

---

## Références

* [Environnements](04_environment.md)
* [Reverse proxy](06_reverse-proxy.md)
* [Déploiement](11_deployment.md)

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="04_environment.md">04 - Environnement</a>
    </td>
    <td align="right">
      <a href="06_reverse-proxy.md">06 - Reverse Proxy</a>
    </td>
  </tr>
</table>
