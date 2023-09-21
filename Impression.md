# Gestion et génération de documents 

![modele_impression drawio](https://user-images.githubusercontent.com/3356536/225561333-87a3ba35-8d6d-4efa-b553-69bc8dc92c41.png)


## Sommaire

- [Gestion et génération de documents](#gestion-et-génération-de-documents)
	- [Sommaire](#sommaire)
	- [Activation du module](#activation-du-module)
	- [Autoriser les groupes à générer des documents](#autoriser-les-groupes-à-générer-des-documents)
	- [Configurer le format de papier](#configurer-le-format-de-papier)
	- [Définir les formulaires nécessitant un modèle d'impression](#définir-les-formulaires-nécessitant-un-modèle-dimpression)
	- [Création du modèle d'impression](#création-du-modèle-dimpression)
	- [Paragraphes du modèle d'impression](#paragraphes-du-modèle-dimpression)
		- [Carte](#carte)
			- [Configuration d'un projet QGIS](#configuration-dun-projet-qgis)
		- [Paragraphe libre](#paragraphe-libre)
		- [Contacts](#contacts)
		- [Auteur](#auteur)
		- [Détails](#détails)
		- [Planning](#planning)
		- [Ligne horizontale](#ligne-horizontale)
		- [Commentaires des services](#commentaires-des-services)
		- [Commentaires du secrétariat](#commentaires-du-secrétariat)
		- [Statut](#statut)
		- [Adresse de facturation](#adresse-de-facturation)
		- [Destinataire](#destinataire)
                - [Aide](#aide)
	- [En-têtes et pieds de page du modèle d'impression](#en-têtes-et-pieds-de-page-du-modèle-dimpression)
		- [Numéro de page](#numéro-de-page)
		- [Date et heure](#date-et-heure)
		- [Texte libre](#texte-libre)
		- [Logo](#logo)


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

Configuration commune à tous les types de paragraphes :
* `Ordre du paragraphe` : Permet de définir dans quel ordre les paragraphes doivent être placés. Pour ajouter un paragraphe entre 2 éléments, il suffit d'ajouter un numéro compris entre les deux paragraphes pour que tout se mette a jour lors de l'enregistrement
* `Espace vide au dessus` : Permet de définir en pixel, l'espace vide, relatif au paragraphe précédent
* `Nouvelle page` : Saut de page, le paragraphe commence sur une nouvelle page
* `Titre` : Ajoute un titre avant le paragraphe
* `Taille des titres` : Différents styles de titres, allant de `Titre 1` (plus grand) à `Titre 6` (plus petit)


### Carte

Place une carte avec les points saisis dans la demande

![image](https://user-images.githubusercontent.com/36194606/225586962-f124956a-5964-45d1-83b6-6fc72206c65b.png)

Configuration d'un paragraphe de type carte :
* `Fichier QGIS '*.qgs'` : Fichier généré sur QGIS. Un fichier par défaut est fourni si l'utilisateur laisse le champ vide 
* `Nom du modèle QGIS` : Référence au nom de la couche dans QGIS à afficher lors de l'impression


#### Configuration d'un projet QGIS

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

Permet de saisir du texte libre et d'utiliser des variables contenant les données de la demande ainsi que de l'entité administrative.

Celui-ci utilise :
* `CKEditor` : voir la [documentation](https://ckeditor.com/docs/).
* `Jinja` : ⚠️ Le langage jinja permet de configurer de façon extrêmement souple et puissante des bloc sur mesure. Néanmoins, en cas de modification du modèle de données Geocity, celà nécessitera des adaptations ⚠️. Voir la [documentation](https://jinja.palletsprojects.com/en/3.1.x/)

![image](https://user-images.githubusercontent.com/36194606/225587054-adfb8f7c-4080-4619-adaf-9ecc39c9fb61.png)

Configuration d'un paragraphe de type paragraphe libre:
* `Alignement du texte` : Aligner le texte en `justifié`, à `gauche` ou à `droite`
* `Emplacement du bloc` : Indique si le paragraphe doit utiliser toute la largeur, se trouver que sur la moitié gauche ou la moitié droite
* `Contenu` : Lieu de saisie pour le texte

Filtres personnalisés :
* Formatage de champ date en DD.MM.YYYY : `format_date` (ex : `{{ item.fields.ma_date.value|format_date }}`)

Quelques exemples :
* Afficher le nom des formulaires
> ```python
> {% for form in request_data.properties.submission_forms_names.values() %}
> {{form}}
> {% endfor %}
> ```
* Afficher toutes les données disponibles, relatives à la demande
> ```python
> {{request_data}}
> ```
* Afficher les données des commentaires/champs remplis par l'utilisateur. (Les données sont également présentes au-dessus, mais l'accès y est plus difficile)
> ```python
> {{form_data}}
> ```
* Afficher le nom court de la demande
> ```python
> {{request_data.properties.submission_shortname}}
> ```
* Afficher tous les formats de dates (date de la génération)
> ```python
> {{date}}
> ```
* Sélectionner un format de date
> ```python
> {{date[0]}}
> ```
* Signature centrée, alignement du texte centre (coller ceci après avoir cliquer sur `source`)
```html
<table cellspacing="0" style="margin-left:auto; margin-right:auto; text-align:center; width:80%">
	<tbody>
	</tbody>
	<tbody>
		<tr>
			<td style="border-bottom:none">&nbsp;</td>
			<td style="border-bottom:none">Service de ...</td>
			<td style="border-bottom:none">&nbsp;</td>
		</tr>
		<tr>
			<td style="border-bottom:none">
			<p>le ... :</p>

			<p>&nbsp;</p>

			<p>&nbsp;</p>

			<p>&nbsp;</p>
			</td>
			<td style="border-bottom:none">&nbsp;</td>
			<td style="border-bottom:none">
			<p>la ... :</p>

			<p>&nbsp;</p>

			<p>&nbsp;</p>

			<p>&nbsp;</p>
			</td>
		</tr>
		<tr>
			<td style="border-bottom:none">Monsieur x</td>
			<td style="border-bottom:none">&nbsp;</td>
			<td style="border-bottom:none">Madame x</td>
		</tr>
	</tbody>
</table>
```
* Des exemples concrets sont disponibles dans le paragraphe "Aide" directement dans l'admin de geocity.


### Contacts

Affiche les contacts renseignés dans la demande

![image](https://user-images.githubusercontent.com/36194606/225584390-2b7249f8-ee35-42a1-8eb8-b8580d147005.png)


### Auteur

Affiche l'auteur de la demande

![image](https://user-images.githubusercontent.com/36194606/225584443-f6f0cbd3-d612-4fe8-bb61-535b2c6662a9.png)


### Détails

Affiche les informations de la demande à l'étape détails

![image](https://user-images.githubusercontent.com/36194606/225584509-672d3006-6852-4ba8-aebf-f345341a3b6d.png)

Configuration d'un paragraphe de type détails:
* `Afficher le nom du formulaire` : Affiche le nom du formulaire au dessus des détails
* `Style` : Définis le format au quel les `clefs` `valeurs` sont affichés lors de l'impression
* `Interligne` : Espacement entre les détails, permet de rendre plus lisible 
* `Nom de champs a masquer` : Permet de masquer certains champs inutiles. Ex: Lien vers des images


### Planning

Affiche les date de début et de fin de la demande

![image](https://user-images.githubusercontent.com/36194606/225584832-12fd02c8-079c-402c-98c8-6aa9c33e9d97.png)


### Ligne horizontale

Place une ligne horizontale afin de séparer visuellement 2 paragraphes

![image](https://user-images.githubusercontent.com/36194606/225585541-8f74b8b3-8448-4867-b0e9-a1e2977c4594.png)


### Commentaires des services

Les champs génériques de commentaire

![image](https://user-images.githubusercontent.com/36194606/225585589-fb31d213-4564-4dbc-8531-ccf6b186b9cf.png)


### Commentaires du secrétariat

Les commentaires saisis par les services chargés de la validation lors du processus de circulation

![image](https://user-images.githubusercontent.com/36194606/225585655-e53cd923-d2d0-4489-89f5-ca4eb768278e.png)


### Statut

Affiche le statut actuel de la demande

![image](https://user-images.githubusercontent.com/36194606/225585783-9f27d6c6-f3fa-4a28-8d2b-205fc0812ff9.png)


### Adresse de facturation

Indique le titre du contact, ayant reçu la facturation. (Autre, Entreprise, Propriétaire, etc...)

![image](https://user-images.githubusercontent.com/36194606/225586020-0eed6e60-5feb-42e1-989d-34bcf7c07816.png)


### Destinataire

Destinataire du courrier, se place dans l'encoche de l'enveloppe (publipostage). A placer en tout première place. `Espace vide au dessus` à `40` place le texte correctement pour une taille de police de `12 à 13`

![image](https://user-images.githubusercontent.com/36194606/225586829-e1811e91-43a3-47ec-a352-9c7d916bff6a.png)


Configuration d'un paragraphe de type destinataire:
* `Recommandée` : Affiche en gras "RECOMANDEE" en première ligne


### Aide

Ce paragraphe est disponible afin de visualiser facilement les variables. Celui-ci contient également une aide pour comprendre comment trouver le chemin d'une variable que l'on souhaite afficher


## En-têtes et pieds de page du modèle d'impression

Configuration commune à tous les en-têtes et pieds de page :
* `Page` : Définit sur quelle page la configuration doit s'appliquer
* `Emplacement` : Définit l'emplacement sur le page

### Numéro de page

Affiche le numéro de la page courante

![image](https://user-images.githubusercontent.com/36194606/225587276-fcf28766-748b-4a3e-96da-396c387eb5da.png)


### Date et heure

Affiche la date et heure de l'impression

![image](https://user-images.githubusercontent.com/36194606/225587561-68ff472b-29fb-44fb-ba73-03d9b5ed8195.png)


### Texte libre

Affiche le texte avec la même mise en page que saisie. Ne peut pas contenir de variables

![image](https://user-images.githubusercontent.com/36194606/225587769-1cfdd405-1b27-4db4-9f07-5ef813441ed4.png)

Configuration d'un en-tête et pied de page de type texte libre :
* `Alignement du texte` : Indique dans quel sens le texte s'aligne
* `Contenu` : Permet de définir du contenu. Le multilignes est autorisé


### Logo

Permet de placer un logo sur la page

![image](https://user-images.githubusercontent.com/36194606/225588448-6032730c-c5fd-4c73-bb46-b942d494fadf.png)

Configuration d'un en-tête et pied de page de type logo :
* `Logo` : Image au format PNG
* `Taille` : Modifie la taille de l'image. Celui-ci est un pourcentage de la marge disponible