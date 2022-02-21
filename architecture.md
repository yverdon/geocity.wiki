# Architecture logicielle


## Application Web 

Geocity est écrit en python dans le très répandu framework Open Source [Django](https://www.djangoproject.com/) et fait appel à de nombreuses dépendances intégrés à ce framework. Les fonctionnalités spatiales reposent sur la contribution django-gis (aka GeoDjango) faisant partir intégrante de [Django](https://docs.djangoproject.com/en/4.0/ref/contrib/gis/) 

## Moteur d'impression

La génération de documents PDF dans Geocity repose entièrement sur le SIG Open Source [QGIS](https://qgis.org) et QGIS-Server. La configuration de modèles d'impression exploite l'API WFS3 (OGC Open Feature API) de Geocity ainsi que l'authentification oAuth2 supportée nativement par QGIS

## Base de donnée

Geocity repose sur Postgres 13+ et Postgis 2.3+
