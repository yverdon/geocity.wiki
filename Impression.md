# Gestion et génération de documents 

![modele_impression drawio](https://user-images.githubusercontent.com/3356536/225561333-87a3ba35-8d6d-4efa-b553-69bc8dc92c41.png)


## Activation du module

À l'étape **1.4 Formulaires**, sélectionner un formulaire et se rendre dans `Modules complémentaires`, cocher `Activer la gestion des documents`

![image](https://user-images.githubusercontent.com/36194606/225272952-87793d57-faea-4950-80f2-b4e40b625f14.png)


## Autoriser les groupes à générer des documents

Pour les groupes d'utilisateurs autorisés, ajouter la permission 

_reports | 3.2 Modèles d'impression | Générer des documents pdf_

**Sans ceci, la génération des documents provoquera une erreur lors de l'impression**


## Configurer le format de papier

À l'étape **3.1 Formats de papier**, il faut créer le format de papier sur le quel se base les modèles d'impression.

![image](https://user-images.githubusercontent.com/36194606/225248796-bb303277-efa7-49c1-8bb1-3992a7556244.png)

Configuration d'un format de papier :
* `Nom` : Définit le nom sous le quel sera le format de papier afin de l'assigner a l'étape **3.3 Modèles d'impression**
* `Largeur` : Largeur de la feuille en mm. (210 pour du A4)
* `Hauteur` : Hauteur de la feuille en mm. (297 pour du A4)
* `Marge: haut, droite, bas, gauche` : Valeur en pixels. Définit la bordure du document, ainsi que l'espace disponible pour y placer les `En-têtes et pieds de page`
* `Police` : Définir la police d'écriture, celle-ci doit provenir de [Google Fonts](https://fonts.google.com/)
* `Taille de la police` : Définit la taille dans tout le document sauf les bordures
* `Taille de la police en-tête et pied de page` : Définit la taille que dans les bordures
* `Papier à en-tête` : Image d'arrière plan. Un `PNG` de la même taille que `Largeur` et `Hauteur` peut-être placé. Si aucune image n'est fournie, l'image d'arrière plan sera toute blanche


## Définir les formulaires nécessitant un modèle d'impression

Pour chaque **1.4 Formulaires** nécessitant un **3.3 modèle d'impression**, il faut créer un **3.2 Type de document**

![image](https://user-images.githubusercontent.com/36194606/225264559-a929e48d-3b19-4a86-ad88-4ec773fa1afa.png)

Configuration d'un type de document:
* `Nom` : Définit le nom du type de document. Visible que dans la liste de **3.2 Type de document**. (Afin de simplifier la gestion, reprendre le nom du formulaire)
* `Formulaires` : Définit le formulaire pour le quel le modèle d'impression va être créer
* `Type de document`
  * `Nom `: Définit le nom du type de document. Visible à l'étape **3.3 Modèles d'impression** et par le pilote lorsqu'il sélectionne le document à imprimer. Il est possible de donner plusieurs noms à ce même document en cliquant sur `Ajouter un autre Type de document`. (Afin de simplifier la gestion, reprendre le nom du formulaire)


## Création du modèle d'impression

À l'étape **3.3 Modèles d'impression** on lie un **3.2 Type de document** qui fait référence à des **1.4 Formulaires** ainsi qu'un **3.1 Formats de papier** afin de définir les `Paragraphes` et `En-têtes et pieds de page`.

![image](https://user-images.githubusercontent.com/36194606/225268219-a838ea21-7023-407b-b23b-eb8243a51a38.png)

Configuration d'un modèle d'impression:
* `Nom` : Visible dans la liste de **3.3 Modèles d'impression** et par le pilote lorsqu'il sélectionne le document à imprimer
* `Format de papier` : Sélectionner le **3.1 Formats de papier** précédemment créé
* `Types de documents` : Sélectionner les **3.2 Type de document** précédemment créé, afin d'appliquer ce modèle d'impression aux bons formulaires
* `Visible` : Permet de masquer des modèles d'impression. Cette fonctionnalité est utilisée pour empêcher de générer manuellement les documents liés au paiement.


## Paragraphes du modèle d'impression

## En-têtes et pieds de page du modèle d'impression


***

***

***
# OLD - TO DELETE


## 1.7 Configuration des types de documents
+ Ajouter 1.7 Configuration des types de documents

Ajouter un document parent

![image](https://user-images.githubusercontent.com/7092116/176405384-f2b0ca04-b9f2-4157-8bc0-864e95087cd3.png)
+ Ajouter 1.7 Configuration des types de documents

Ajouter un document enfant

![image](https://user-images.githubusercontent.com/7092116/176405587-5464a7b0-3b7e-406a-98e8-d0b2470f72eb.png)

## 5.1 Configuration des modèles d'impression de rapport

Choisir la taille de la page, les marges, la police et le papier à en-tête, format recommandé PNG.

![image](https://user-images.githubusercontent.com/7092116/176423468-344bad2b-2a5e-4cef-8e42-99b8c2bde6d8.png)

## 5.2 Configuration des rapports

![image](https://user-images.githubusercontent.com/7092116/176424336-b05a1677-06e2-43df-9747-a2e559c7fc93.png)

## Sections

⚠️ v2.0.0-beta: l'ordre des section doit obligatoirement être introduit manuellement, sinon la section n'est pas sauvée

### Bloc "carte"

**Ajouter les données Geocity**


**Prérequis: avoir configuré une connexion, obligatoirement nommée geocity dans QGIS [Configuration QGIS oAuth](https://github.com/yverdon/geocity/wiki/OAuth-configuration)**



* Dans QGIS 3.22, ajouter les données de l'api WFS3 ```/wfs3``` avec authentification **(authcfg=geocity)** et ajouter toutes les couches disponibles en n'oubliant pas de spécifier le SCR de la couche en 2056


Si les données n’apparaissent pas, pensez à contrôler le SCR de la couche et du projet

![image](https://user-images.githubusercontent.com/3356536/176134808-4e16f2ce-d52d-42c9-a022-2ed3ae77f536.png)


**Veillez également à ne PAS cocher la case "Requêter uniquement les entités dans la vue courante"**

![image](https://user-images.githubusercontent.com/3356536/176135638-d2a0b627-21fc-42f8-9315-629b975fc2d5.png)

* Ajouter toutes les autres sources OGC publiques souhaitées (WMS/WFS/WMTS)

* Créer un modèles d'impression en utilisant la couche ```permits``` comme couche de couverture de l'atlas

**Il n'est pas nécessaire et pas recommandé d'ajouter des filtre liés à l'entité active de l'atlas cas de toute façon, la génération de la carte filtre les données pour le numéro du permis actif.**


* Enregistrer le projet
* Charger le projet dans le bloc map de l'interface d’administration et définir le bon nom pour le composeur d'impression

### Paragraphe libre

Se référer à la documentation CKEditor: https://ckeditor.com/ 

⚠️ Le langage jinja permet de configurer de façon extrêmement souple et puissante des bloc sur mesure. Néanmoins, en cas de modification du modèle de données Geocity, celà nécessitera des adaptations ⚠️

Se référer à la documentation [JINJA](https://jinja.palletsprojects.com/en/3.1.x/)

Exemple pour afficher les noms des types de demande (WOT)



`    {% for wot in request_data.properties.permit_request_works_object_types_names.values() %}`
    `{{wot}}`
    `{% endfor %}`

### Statut

À placer de préférence en position 0

### Contact·s

Bloc avec les contacts en 2 colonnes

### Auteur

Bloc avec l'auteur, demi-largeur

### Détail·s

Les informations saisies par l'utilisateur à l'étape "détails"

### Planning

La date minimale et maximale de fin

### Ligne horizontale

Simple balise `<hr>`

### Commentaire·s du secrétariat

Les champs génériques de commentaire

### Commentaire·s des services

Les commentaires saisis par les services chargés de la validation lors du processus de circulation






***
