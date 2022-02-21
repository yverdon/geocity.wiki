# Architecture logicielle

Le déploiement de Geocity repose sur [Docker](https://www.docker.com/). 

## Framework et base de données

### Application Web 

Geocity est écrit en python dans le très répandu framework Open Source [Django](https://www.djangoproject.com/) et fait appel à de nombreuses dépendances intégrés à ce framework. Les fonctionnalités spatiales reposent sur la contribution django-gis (aka GeoDjango) faisant partir intégrante de [Django](https://docs.djangoproject.com/en/4.0/ref/contrib/gis/) 

![image](https://user-images.githubusercontent.com/3356536/154940296-e3be6577-b34d-41de-b759-9556bae15f22.png)


### Moteur d'impression

La génération de documents PDF dans Geocity repose entièrement sur le SIG Open Source [QGIS](https://qgis.org) et QGIS-Server. La configuration de modèles d'impression exploite l'API WFS3 (OGC Open Feature API) de Geocity ainsi que l'authentification oAuth2 supportée nativement par QGIS




### Base de donnée

Geocity repose sur Postgres 13+ et Postgis 2.3+. En production, il reste recommandé de conserver la base de données directement sur l'hôte. 

## Composition de production

En production seuls 2 containers sont requis: web et qgisserver

## Composition de développement

Pour le développement 2 containers peuvent être ajouté: postgres et mailhog.

Le container postgres permet de travailler en local sans avoir à monter un serveur postgres.

Le container mailhog permet de suivre de façon simple et lisible les notifications générés par l'application




