⚠️ PAS EN PRODUCTION

# Configuration des modèles d'impression

## Bloc "carte"


**Prérequis: avoir configuré une connexion, obligatoirement nommée geocity dans QGIS [Configuration QGIS oAuth](https://github.com/yverdon/geocity/wiki/OAuth-configuration)**



* Dans QGIS 3.22, ajouter les données de l'api WFS3 ```/wfs3``` avec authentification **(authcfg=geocity)** et ajouter toutes les couches disponibles en n'oubliant pas de spécifier le SCR de la couche en 2056

![image](https://user-images.githubusercontent.com/3356536/176134808-4e16f2ce-d52d-42c9-a022-2ed3ae77f536.png)




* Ajouter toutes les autres sources OGC publiques souhaitées (WMS/WFS/WMTS)

* Créer un modèles d'impression en utilisant la couche ```permits``` comme couche de couverture de l'atlas

* Enregistrer le projet
* Charger le projet dans le bloc map de l'interface d'admninistration et définir le bon nom pour le composeur d'impression