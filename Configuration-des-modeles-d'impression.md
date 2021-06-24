# Création d'un modèle d'impression

Les modèles d'impression de Geocity se réalisent dans l'application Open Source QGIS https://qgis.org

La version actuellement supportée est QGIS 3.16 LTR

## Sources de données

### Introduction

Le seul CRS supporté est le nouveau système de projection suisse MN95 ou EPSG:2056

Les fonds de plans en mode image s'ajoutent de façon classique en EPSG:2056

Les données de Geocity sont fournies sous la forme d'une API REST Geojson sont les options sons les suivantes:


1.- Filtre par ID:  /rest/permits/?permit_request_id=1 
2.- Filtre par triplet Entité - Type - Objet/rest/permits/?works_object_type=1
3.- Filtre par status /rest/permits/?status=0
4.- **Filtre par type de géométrie /rest/permits/?geom_type=lines | points | polygons** 

**Ce dernier point est particulièrement important car QGIS ne supporte pas les collections de géométries multi-types!**

### Authentification

L'authentification basique n'est pas autorisée par le service Geojson, vous devrez donc obtenir un token - renouvelable - valide 10h lors de vos tâches de mise en place des modèles d'impression. La procédure pour obtenir le jeton d'authentification est décrite ici: [oAuth2 Bearer Token help](https://github.com/yverdon/geocity/blob/main/docs/OAuth2_access_api.md)
 
Une fois le jeton obtenu, vous devez l'ajouter à votre source de données. Il s'agit dans QGIS d'une source de données [OGR https geojson](https://docs.qgis.org/3.16/fr/docs/user_manual/managing_data_source/opening_data.html#loading-a-layer-from-a-file)

Pour que le serveur d'impression fonctionne, il est indispensable dans la version 1.2 de spécifier le paramètre username=mon_user_name afin que le modèle d'impression fonctionne correctement.

Nous auront ainsi typiquement l'url: https://geocity.ch/rest/permits

`https://geocity.mapnv.ch/rest/permits/?format=json&access_token=blablablabla&username=johndoe`

**Vous devez spécifier format=json pour ne pas obtenir la documentation du service mais bien les données**

## Activation des fonctionnalités d'atlas

### Du bon usage des couches virtuelles

Dans QGIS, une fois votre source ajoutée:

1. aller dans Couches => Créer une couche => Nouvelle couche virtuelle
2. cocher la case colonne d'identifiant unique et préciser `permit_request_id`
3. utilisez cette couche comme couche de couverture de l'atlas

Le module d'impression ne fonctionne pas en l'état dans cette étape supplémentaire

### Activer l'atlas

[[https://github.com/yverdon/geocity/blob/main/docs/wiki/activation-atlas.PNG]]

### Définition de la couche de couverture

[[https://github.com/yverdon/geocity/blob/main/docs/wiki/atlas.PNG]]

### Autoriser l'impression de plus d'une page d'atlas à la fois


[[https://github.com/yverdon/geocity/blob/main/docs/wiki/allow-more-than-one-feature-in-atlas.PNG]]


## Mise en forme du modèle d'impression

Se référer à l'aide QGIS [Composeur d'impression QGIS](https://docs.qgis.org/3.16/fr/docs/user_manual/print_composer/overview_composer.html)

### Intégration d'images

Utiliser des fichier SVG de préférence et choisir l'option "encapsuler le fichier" ou "
depuis une url" si celle si est publique et atteignable en tous temps.

[[https://github.com/yverdon/geocity/blob/main/docs/wiki/encasulate_svg.png]]

### Récupération des valeurs de champs json

`map_get(json_to_map( "WorksObjectPropertyValue-6" ),'Adresse')`


## Chargement du modèle d'impression

Dans l'interface d'administration, il est possible de lier N modèle d'impression à une combinaison entité-type-objet.

Au chargement, l'URL de base du webservice geocity est remplacée par l'adresse interne du service d'impression. Ceci implique que vous devez conserver votre projet en local pour des modification futures si vous ne souhaitez pas devoir modifier l'url du service à chaque ouverture!

[[https://github.com/yverdon/geocity/blob/main/docs/wiki/insertion-model-impression.PNG]]

