⚠️ PAS EN PRODUCTION

# Configuration des modèles d'impression

## Bloc "carte"

⚠️ 
**Prérequis: avoir configuré une connexion, obligatoirement nommée geocity dans le gestionnaire de connexion de QGIS [Configuration QGIS oAuth](https://github.com/yverdon/geocity/wiki/OAuth-configuration)**
⚠️ 


* Dans QGIS 3.22, ajouter les données de l'api WFS3 ```/wfs3``` avec authentification **(authcfg=xxxx)**

* Ajouter toutes les autres sources OGC publiques souhaitées (WMS/WFS/WMTS)

* Créer un modèles d'impression en utilisant la couche ```permits``` comme couche de couverture de l'atlas

* Enregistrer le projet
* Charger le projet dans le bloc map de l'interface d'admninistration et définir le bon nom pour le composeur d'impression