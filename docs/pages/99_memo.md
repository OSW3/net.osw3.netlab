![NetLab](../assets/banner.jpg)


## `dev` environment

1. Aller sur la branche `dev`

    ```sh
    git checkout dev
    ```

2. Evolution du code
    
    Modifier les scripts, le code, le Docker, etc.

3. Commit les changements

    ```sh
    git add .
    git commit -m "commit message"
    git push origin dev
    ```

4. Aller sur la branche `stage` et merger `dev`

    ```sh
    git checkout stage
    git merge dev
    git push origin stage # declenche le workflow 'deploy stage'
    ```

6. Tester l'application sur le remote
    aller sur le domaine stage.power365.fr

    si stage est validé, faire :

7. Créer un tag

    ```sh
    git checkout main
    git merge stage 
    git push origin main
    git tag -a v1.0.0 -m "Déploiement main"
    git push origin v1.0.0
    ```
    déclenche le workflow "deploy main"





















## utils

### Monitoring

Monitoring du réseau Proxy
```sh
docker logs -f reverse_proxy__nginx
```

Monitoring des conteneurs du projet
```sh
docker logs -f power365__stage__php
docker logs -f power365__stage__nginx
```


---

### Rebuild les conteneurs du projet `stage`

```sh
docker compose -f environments/stage/docker-compose.yml down
docker compose -f environments/stage/docker-compose.yml build --no-cache 
docker compose -f environments/stage/docker-compose.yml up

```


---

### Connecter le conteneur au proxy

```sh
docker network connect reverse_proxy__net power365__stage__nginx
```


---

### Tester et recharger le conteneur ngix du proxy

```sh
docker exec -it reverse_proxy__nginx nginx -t
docker exec -it reverse_proxy__nginx nginx -s reload
```



htpasswd -c docker/containers/nginx/secrets/.htpasswd_staging com.morganelust










        "osw3/symfony-blog": "*",
        "osw3/symfony-breadcrumb": "*",
        "osw3/symfony-comments": "*",
        "osw3/symfony-ecommerce": "*",
        "osw3/symfony-faq": "*",
        "osw3/symfony-iam": "*",
        "osw3/symfony-manager": "*",
        "osw3/symfony-media": "*",
        "osw3/symfony-pagination": "*",
        "osw3/symfony-search": "*",
        "osw3/symfony-utils": "*",
        "osw3/symfony-ux": "*",
        
        "symfony/monolog-bundle": "^3.10",
        
        "symfony/serializer": "6.4.*",
        
## Maker

```sh
composer require --dev symfony/maker-bundle
```

---

## Template / Twig

```sh
composer require symfony/twig-bundle
composer require symfony/ux-twig-component
```

---

## Entity & Database

```sh
composer require doctrine/doctrine-bundle
composer require doctrine/doctrine-migrations-bundle
composer require doctrine/orm
composer require --dev doctrine/doctrine-fixtures-bundle
composer require doctrine/dbal
composer require gedmo/doctrine-extensions
composer require ramsey/uuid-doctrine
composer require stof/doctrine-extensions-bundle
```

--- 

## Form

```sh
composer require symfony/form
composer require symfony/validator
composer require symfony/security-csrf
```

---

## Debug

```sh
composer require --dev symfony/debug-bundle
composer require --dev symfony/stopwatch
composer require --dev symfony/var-dumper
composer require --dev symfony/web-profiler-bundle
```

---

## Media & Assets

```sh
composer require symfony/webpack-encore-bundle
composer require symfony/stimulus-bundle
npm i --save-dev @symfony/stimulus-bridge
composer require claviska/simpleimage
npm i @fortawesome/fontawesome-free
npm i postcss-modules
npm i --save-dev webpack-notifier
npm i --save-dev file-loader
npm i --save-dev postcss-loader
npm i --save-dev regenerator-runtime
npm i --save-dev sass
npm i --save-dev sass-loader
npm i --save-dev ts-loader
npm i --save-dev typescript
```

---

## Authentication

```sh
composer require knpuniversity/oauth2-client-bundle
composer require league/oauth2-facebook
composer require league/oauth2-google
```

---

## Translation

```sh
composer require symfony/translation
composer require symfony/intl
```

---

## Workflow

```sh
composer require symfony/workflow
```

---

## Config

```sh
npm i dotenv
```
