# Création d'un modèle d'impression

Les modèles d'impression de Geocity se réalisent dans l'application Open Source [QGIS](https://qgis.org).

La version actuellement supportée est QGIS 3.22.

## Sources de données

Geocity fournit une API [WFS3 / OGC API - Feature](https://ogcapi.ogc.org/features/) partielle.    
Toutes les spécifications WFS ne sont pas implémentées et cette API n'est accessible qu'en lecture seule.

### Introduction

Le seul CRS supporté est le nouveau système de projection Suisse MN95 ([EPSG:2056](https://epsg.org/crs_2056/CH1903-LV95.html)).

Les fonds de plans en mode image s'ajoutent de façon classique en [EPSG:2056](https://epsg.org/crs_2056/CH1903-LV95.html).

Les données de Geocity sont fournies sous la forme d'une API [WFS3 / OGC API - Feature](https://ogcapi.ogc.org/features/).

**L'URL de la ressource est: https://votre-instance-geocity.ch/wfs3/ Notez que le slash ´/´ à fin est indispensable**

Lors du premier ajout de cette source de données à votre projet, vous devrez configurer le processus d'authentification [OAuth2](https://oauth.net/2/).     Cette procédure est décrite [ici](https://github.com/yverdon/geocity/blob/main/docs/OAuth2_Qgis.md).

## Authentification avec [OAuth2](https://oauth.net/2/)

L'authentification se fait grâce au protocole [OAuth2](https://oauth.net/2/) entièrement supporté par QGIS.    
La configuration générale est documentée ici: https://docs.qgis.org/3.22/en/docs/user_manual/auth_system/auth_overview.html#authentication-methods 

Le informations d'authentification sont stockées dans le profil utilisateur QGIS. 

**Les références à cette configuration seront supprimée lors de l'upload du fichier .qgs dans Geocity.    
Veillez donc à conserver votre document .qgs de travail sur votre poste local!**

Si les données n'apparaissent pas, veillez définir le CRS de la couche ainsi que le CRS du projet dans QGIS.

## Activation des fonctionnalités d'atlas

Afin d'utiliser l'atlas QGIS (dans le composeur d'impression), il faut avoir préalablement chargé la source [WFS3 / OGC API - Feature](https://ogcapi.ogc.org/features/) de Geocity dans le projet.

**En raison d'un bug du côté de QGIS, vous devez utiliser une couche virtuelle comme couche de couverture de l'atlas QGIS afin de la clé primaire des données soit correctement comprise par QGIS.**

Dans QGIS, une fois la source [WFS3 / OGC API - Feature](https://ogcapi.ogc.org/features/) Geocity ajoutée:

1. Créer une nouvelle Couche Virtuelle (Virtual Layer) dans le Gestionnaire de Source de Données (_Data Source Manager_)
1. Utiliser la bouton Importer pour sélectionner la couche de base (par défaut `permits`)
1. Cocher la case "☑ Colonne d'identifiant unique" ("_Unique identifier column_") au bas de la fenêtre qui s'est ouverte et préciser `permit_request_id`,
1. Utiliser cette couche comme couche de "Couverture" de l'atlas ("_Coverage layer_").

Le module d'impression ne fonctionne pas en l'état sans cette étape supplémentaire [03.11.2021]

### Activation de l'atlas

Créer un nouveau projet d'impression à l'aide du menu "Project > New Print Layout..."

1. Activer le mode "Atlas"
1. Ajouter un bloc "Carte", avec comme propriétés
    1. Echelle : mettre une valeur (p. ex. `2000`)
    1. ☑ Contrôlé par Atlas, avec "Échelle fixe"

[[images/modeles-impression/activation-atlas.PNG]]

### Définition de la couche de couverture

Il faut **impérativement** choisir la couche virtuelle précédemment créée comme couche de couverture de l'Atlas.    
En effet, sans clé primaire, l'impression ne fonctionnera pas.

[[images/modeles-impression/atlas.PNG]]

### Autoriser l'impression de plus d'une page d'atlas à la fois

Au niveau des propriétés générales du projet QGIS "Project > Properties", dans l'onglet "QGIS Server", il faut mettre une valeur plus grande que `1`  pour la variable "Maximum features for Atlas print requests":


[[images/modeles-impression/allow-more-than-one-feature-in-atlas.PNG]]

## Mise en forme du modèle d'impression

Se référer à l'aide QGIS [Composeur d'impression QGIS](https://docs.qgis.org/3.16/fr/docs/user_manual/print_composer/overview_composer.html)

### Intégration d'images

Utiliser des fichier SVG de préférence et choisir l'option "encapsuler le fichier" ou "
depuis une url" si celle si est publique et atteignable en tous temps.

[[images/modeles-impression/encasulate_svg.png]]

### Récupération des valeurs de champs json

`map_get(json_to_map("permit_request_works_object_property_value_6"), 'Adresse')`

La suffixe numérique étant l'id `permit_request_works_object_type`

## Chargement du modèle d'impression

Dans l'interface d'administration, sous le point "1.4 Configurations type-objet-entité administrative" (http://localhost:9095/admin/permits/worksobjecttype/ il est possible de lier N modèle(s) d'impression à une combinaison entité-type-objet.

Au chargement, l'URL de base du webservice Geocity est remplacée par l'adresse interne du service d'impression.    
Ceci implique qu'il faut conserver le projet en local (!) pour soumettre de nouvelles modifications si vous ne souhaitez pas devoir modifier l'URL du service à chaque ouverture!

[[images/modeles-impression/insertion-model-impression.PNG]]