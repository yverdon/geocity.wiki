# Création d'un projet QGIS avec les données Geocity

Les outils d'impression de Geocity reposent sur le logiciel Open Source QGIS Server. 

Des connaissances de ce logiciel sont requises pour configurer un modèle d'impression. En particulier:
- Le standard d'authentification [oAuth](https://docs.qgis.org/3.22/en/docs/user_manual/auth_system/auth_overview.html#authentication-configurations)
- Le standard [OGC API Features](https://docs.qgis.org/3.22/en/docs/server_manual/services.html#wfs3-ogc-api-features) (aka WFS3)
- Les couches [virtuelles QGIS](https://docs.qgis.org/3.22/en/docs/user_manual/managing_data_source/create_layers.html?#creating-virtual-layers)

[📢 Mode d'emploi: Configuration oAUTH](https://github.com/yverdon/geocity/wiki/OAuth-configuration)

📢  Si vous n'êtes pas à l'aise avec ces outils, contactez un des [partenaires du projet Geocity](https://geocity.ch/about/#partners) qui pourra vous apporter un appui professionnel. 

## Ajouter les sources OAPIF Geocity dans un projet QGIS

L'accès aux données de l'API Geocity demande une authentification. Celle-ci repose sur le standard oAuth supporté par QGIS. L'API de Geocity respecte la norme OGC OAPIF afin d'assurer l'interopérabilité de la solution.

### 1. Configurer oAuth afin de pouvoir accéder aux données

⚠️ En cas d'échec de l'authentification, QGIS doit être fermé et ouvert à nouveau, de force au besoin.

🚀 **Une fois votre connexion oAuth configurée correctement, aller dans les préférences de QGIS (Options/Authentification 🔒 ) et changez son ID en `geocity`**. Ainsi le projet par défaut sera directement utilisable sur votre poste.

### 2. Ajouter les couches permits, permits_point, permits_line, permits_poly

🚀 **Raccourci possible!**

Une fois que votre configuration fonctionne et que vous parvenez à ajouter les sources OAPIF de Geocity, vous pouvez télécharger ce [projet QGIS](https://github.com/yverdon/geocity/blob/main/qgisserver/report_template_local_geocity_ch.qgs) d'exemple, l'ouvrir avec QGIS et remplacer les sources invalides par configuration OAPIF. Ainsi les étapes ci-dessous ne seront pas nécessaires.

À l'ouverture du projet, la majorité des couches seront indiquées comme inutilisables par QGIS, **choisissez de conserver les couches inutilisables**. 

Ensuite, pressez sur l'icône 🔺 figurant à droite des couches `permits_v`, `permits_point_v`, `permits_line_v` et `permits_poly_v` dans l'arbre des couches QGIS et définissez la source correctement à l'aide de la configuration réalisée ci-dessus.

Sauver le projet, fermez-le et ouvrez-le à nouveau afin que les couches virtuelles se mettent à jour.

⚠️ **Les noms des couches Geocity sont fixés et ne doivent pas être modifiés dans le projet QGIS**

### 3. Créer des couches virtuelles afin de définir la clef primaire indispensable pour l'impression

**Les noms de ces couches sont fixés et ne doivent pas être modifiés et les expressions ci-dessous sont à respecter scrupuleusement**

`permits_v`
- Requête: `select * from permits;`
- Colonne d'identifiant unique: `permit_request_id`

`permits_point_v`
- Requête: `select permit_request_id, geometry from permits_point union all select null, null;`
- Colonne d'identifiant unique: `permit_request_id`

`permits_line_v`
- Requête: `select permit_request_id, geometry from permits_line union all select null, null;`
- Colonne d'identifiant unique: `permit_request_id`

`permits_poly_v`
- Requête: `select permit_request_id, geometry from permits_poly union all select null, null;`
- Colonne d'identifiant unique: `permit_request_id`

⚠️ **Pour toutes ces couches définir le CRS à `EPSG:2056` et s'assurer que le CRS du projet est également à `EPSG:2056`**

## Configuration du modèle d'impression

La génération des documents PDF dans Geocity repose sur les [atlas QGIS](https://docs.qgis.org/3.22/en/docs/user_manual/print_composer/overview_composer.html).

### Configuration du projet QGIS

Au niveau des propriétés générales du projet QGIS "Project > Properties", dans l'onglet "QGIS Server", il faut mettre une valeur plus grande que `1`  pour la variable "Maximum features for Atlas print requests":

### Couche de couverture

⚠️ Quelque soit le modèle d'impression, la couche de couverture de l'atlas doit impérativement être la couche `permits_v`.

⚠️ Il n'est pas recommandé d'appliquer un filtre sur les entités de l'atlas, ceci rendrait votre projet fragile face à une éventuel renommage du type de demande. Le générateur d'impression est conçu de manière à assurer de bonnes performances lors de la génération de documents.

📢  Pour le rendu cartographique, il est recommandé d'utiliser l'option "*Échelle prédéfinie (meilleur ajustement)*" afin que le centrage des entités cartographiques se fasse au mieux. Veillez à définir les échelles par défaut au niveau du projet QGIS.

### Intégration d'images dans le modèle d'impression

Utiliser des fichier SVG de préférence et choisir l'option "encapsuler le fichier" ou "
depuis une url" si celle si est publique et atteignable en tous temps sans aucune restriction.

[[images/modeles-impression/encasulate_svg.png]]

## Chargement du modèle d'impression dans Geocity

Dans l'interface d'administration, sous le point "1.4 Configurations type-objet-entité administrative" (http://localhost:9095/admin/permits/worksobjecttype/ il est possible de lier N modèle(s) d'impression à une combinaison entité-type-objet.

Au chargement, l'URL de base du webservice Geocity est remplacée par l'adresse interne du service d'impression.    
Ceci implique qu'il faut conserver le projet en local (!) pour soumettre de nouvelles modifications si vous ne souhaitez pas devoir modifier l'URL du service à chaque ouverture!

⚠️ Le nom du template d'impression doit impérativement être configuré correctement

### Fonctions de rendu des attributs de l'API Geocity

L'API de Geocity, de part la nature souple et générique de la solution, contient des champs dont le contenu se trouve sous la forme de données JSON à plusieurs niveaux.

🚀 Afin de simplifier la mise en page, des expressions QGIS additionnelles ont été écrites pour Geocity. Pour les rendre disponibles, il faut ajouter [ce fichier](https://github.com/yverdon/geocity/blob/main/qgisserver/plugins/geocity_expressions/geocity_expressions.py) dans votre profil utilisateur 
 QGIS. Utiliser ces fonctions vous évitera un laborieux travail d'adaptation en cas de modification de l'API

Vous verrez alors apparaît un groupe de fonctions "*Geocity*" dans votre instance de QGIS.

⚠️ Ne modifiez pas ces fonctions localement car ces changements ne sont pas reflétés dans le serveur d'impression. En cas de modifications intéressantes pour le projet, merci de réaliser une [PR](https://github.com/yverdon/geocity/pulls).

📢 Ces fonctions retournent du code HTML. Afin que celui-ci soit rendu correctement, il faut activer la case "Rendu en HTML" de l'objet concerné dans le gestionnaire d'impression.

📢 Les objets de type label ne supportent actuellement pas la gestion des saut de page lors de la génération d'atlas. Une solution de contournement est d'utiliser des tableaux, mais ce n'est pas parfait. Une amélioration de QGIS Server sera proposées ultérieurement pour régler ce point.

📢 La police par défaut est actuellement le Time New Roman, de nouvelles polices seront ajoutées par la suite.

#### Auteur de la demande

Fonction `get_permit_author()`

#### Contacts

Fonction `get_permit_author(n)`

Si aucun paramètre n'est passé à la fonction `get_permit_author()` celle-ci retourne l'entier des contacts

#### Planning

Fonction `get_permit_geotime(()`

#### Propriétés (détails) de la demande

Fonction `get_permit_request_properties()`

#### Informations saisies par le service pilote

Fonction `get_permit_amend_properties()`

#### Informations saisies par les services validateur

Fonction `get_permit_validations()`

Si aucun paramètre n'est passé à la fonction `get_permit_validations()` celle-ci retourne l'entier des contacts

### Afficher des attributs spécifiques

⚠️ Vous pouvez utiliser les fonctions classiques de QGIS afin de configurer un modèle d'impression mais cette solution prend du temps et vous exposez vos modèles à des problèmes en cas d'évolution de la structure de l'API.

Admettons avoir un formulaire de type "Stationnement" avec comme objet "Réservation places de parc" et vouloir afficher le champs "Motif de la réservation", il faudrait utiliser l'expression QGIS suivante:

```
map_get(
  json_to_map(
    to_json(
      map_get(
        json_to_map("request_properties"),
        'Réservation places de parc (Stationnement)'
      )
    )
  ),
  'Motif de la réservation'
)
```

⚠️ Mais comme mentionné précédemment cette façon de faire n'est pas recommandée, il est préférable d'utiliser les [fonctions de rendu des attributs de l'API Geocity](#fonctions-de-rendu-des-attributs-de-l'api-geocity).