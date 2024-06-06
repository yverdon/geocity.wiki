# Intégrateur

## Table des matières
* [Définition](#definition)    
* [Guide d'utilisation](#guide)    
  * [Gestion des groupes et des utilisateurs](#role_management)    
    * [Gestion des groupes](#group_management)    
    * [Gestion des utilisateurs](#user_management)    
    * [À propos de l'authentification à deux facteurs (2FA)](#2fa)    
  * [Configuration](#config)    
    * [Entité administrative](#administrative_entity)
      * [Tarification des prestations](#service_fees_pricing)
      * [Types de prestation](#service_fees_types)
    * [Catégories](#categories)
    * [Champs](#fields)
    * [Formulaires](#forms)
    * [Champs (2)](#fields2)
    * [Contacts](#contacts)
    * [Champs de traitement](#processing_fields)
    * [Filtres](#filters)
    * [Formulaires anonymes](#webanon)




## <a id="definition">À quoi correspond le rôle intégrateur ?</a>

Le rôle `intégrateur` s'apparente à un rôle d'administrateur, la différence avec un vrai administrateur est la portée à laquelle ses droits s'arrêtent. Un `administrateur` sera capable de voir tout ce qui existe dans l'application tandis qu'un `intégrateur` ne verra que son `entité administrative` ainsi que tout ce qui lui appartient. Pour posséder quelque chose il suffit de le créer dans l'`interface d'administration Geocity` à l'aide du compte `intégrateur`.

## <a id="guide">Guide d'utilisation du rôle intégrateur</a>

Se connecter à l'interface d'administration de Geocity via le menu en haut à droite ou en ajoutant le suffixe `/admin` à la fin de l'URL du site https://geocity.ch/admin ou mon-sous-domaine.geocity.ch/admin

Voici les différentes étapes pour avoir une `entité administrative` prête à l'usage.

### <a id="role_management">Gestion des groupes et des utilisateurs</a>

Toute entité administrative a besoin d'un ou plusieurs groupes, tels que les `pilotes et/ou validateurs`.

Les `pilotes` permettent de valider et/ou faire les requêtes faites par les utilisateurs de votre `entité administrative`. 

Les `validateurs` permettent de valider les requêtes faites par les utilisateurs de votre `entité administrative`.

On commencera donc par créer le seul groupe réellement nécessaire, qui est celui des `pilotes` et y ajouter un/des utilisateur(s).

#### <a id="group_management">Groupes</a>

Il faut en premier lieu définir un nom de groupe, puisqu'il peut s'agir d'un `pilote`ou d'un `validateur`, pour mieux se retrouver en cas de forte croissance au sein de l'`entité administrative`, il est préférable de terminer le nom par `Pilote` ou `Validateur` derrière le nom de l'`entité administrative`. Exemple : `Yverdon - STE - Secrétariat - Fouilles et dépôts - Pilote`.

**Pilote**
* Nom: _Entité administrative_ - Pilote
* Permissions: Voir les demandes restreintes, Traiter, Classer, Éditer et Valider les demandes
* Description: reprendre le nom
* Validateur: à cocher si le pilote est aussi validateur
* Sélectionné par défaut pour les validations: permet de faire en sorte que les services soient pré-sélectionnés
* Secrétariat: à cocher pour recevoir les notifications
* Entité administrative: spécifier l'entité administrative liée
* 2FA obligatoire:  forcer les membres du groupe à activer la double authentification

Maintenant que le groupe existe, il faut y ajouter des utilisateurs.

**Validateur**
* Nom: _Entité administrative_ - Validateur
* Permissions: Voir les demandes restreintes, Valider les demandes
* Description: reprendre le nom
* Validateur: à cocher
* Sélectionné par défaut pour les validations: permet de faire en sorte que les services soient pré-sélectionnés
* Secrétariat: à décocher
* Entité administrative: spécifier l'entité administrative liée
* 2FA obligatoire:  forcer les membres du groupe à activer la double authentification

Maintenant que le groupe existe, il faut y ajouter des utilisateurs.

#### <a id="user_management">Utilisateurs</a>

C'est à l'utilisateur de créer son propre compte.

Sélectionner un à un les utilisateurs que vous souhaitez définir en tant que `Pilotes `ou `validateurs`.

Vous possédez maintenant des personnes capables de gérer et valider des demandes au sein de votre `entité administrative`. On peut donc procéder à la création de celle-ci.

##### <a id="2fa">Problèmes liés à l'authentification à double facteur</a>

Si un utilisateur perd son téléphone, il est possible de reset le `TOTP devices` en supprimant celui-ci dans l'interface d'admin. L'utilisateur doit alors simplement configurer le deuxième facteur à nouveau sans devoir refaire son compte.

## <a id="config">Configuration</a>

### <a id="administrative_entity">1.1 Configuration de l'entité administrative (commune, organisation)</a>

<!---
TODO: Décrire chaque onglet de l'entité administrative accessible à l'intégrateur dans un sous-chapitre.
-->


:clipboard: **Celui-ci doit-être créé par un super user, puis créer le groupe dans le quel il lie l'entité créée, puis revenir sur l'entité afin d'y assigner le nouveau group, en tant que groupe administrateur pour l'entité**

L'entité administrative à besoin d'un(e): 
  * Nom: Exemple : `Yverdon-les-Bains - Service des Travaux et Environnement - Permis de fouille`
  * Mots-clés: si un ou plusieurs mots-clefs sont saisis (séparés par des virgules, sans accent ni caractères spéciaux) on peut alors pré-filtrer les entités visibles à partir d'une URL: http://localhost:9095/?filter=monmotclef . Ce filtre disparaît à la fermeture de la session. Exemple: https://geocity.ch/?entityfilter=yverdon pour combiner l'entityfilter et le typefilter https://geocity.ch/?entityfilter=yverdon&typefilter=stationnement
  * Numéro OFS: Les entités possédant le même identifiant OFS sont visuellement regroupées
  * Adresse email de l'expéditeur des notifications: 
  * Nom de l'expéditeur des notifications:
  * Signature des emails:
  * Lien: https://mapnv.ch
  * Archives externes: https://mapnv.ch
  * Informations: 
  * Téléphone: 
  * Géométrie. Celle-ci définit le lieu dans lequel les utilisateurs finaux pourront créer leur demande ainsi que le masque cartographique

#### <a id="service_fees_pricing">Tarification des prestations</a>
L'onglet "Tarification des prestations" permet de saisir le coût horaire (unique pour toute l’entité administrative) des prestation horaires.

![geocity_prestations_hourly_rate_definition](https://github.com/yverdon/geocity/assets/61550003/65cc8f38-4890-497d-9af0-f03077ab597b)


#### <a id="service_fees_types">Types de prestation</a>
L'onglet "Types de prestation" permet de définir la liste des prestations individuelle autorisées pour l'entité administrative.

![geocity_prestations_list_definition](https://github.com/yverdon/geocity/assets/61550003/78679ef7-f4b9-44ba-9cf7-e80de309d5f8)

Habituellement il y a deux manières de procéder dans ce second onglet :
1. soit on saisit un montant fixe "Tarif forfaitaire" (en cochant la case « Montant à saisir manuellement ».
Ce montant pourra alors être librement saisi par l'utilisateur – pilote ou validateur).
2. soit on ne saisit pas de montant fixe. C'est alors le taux horaire défini dans l'onglet "[Tarification des prestations](#service_fees_pricing)" qui sera utilisé (l'utilisateur – pilote ou validateur – indiquera alors simplement le nombre d'heures passées à effectuer la prestation).

Dans tous les cas on peut choisir de rendre visible la prestation pour les validateurs de l'entité administrative en cochant la case "Visible par le validateur" (sinon, elle ne sera visible _que_ pour les pilotes).


### <a id="categories">1.2 Configuration des catégories</a>

Les catégories correspondent aux types de demande que les utilisateurs finaux pourront faire. Exemple `Construction, Démolition, Procédés de réclame, Demande de subvention, etc...`.
  * Mots-clés: Exemple: https://geocity.ch/ypefilter=stationnement pour combiner l'entityfilter et le typefilter https://geocity.ch/?entityfilter=yverdon&typefilter=stationnement

Les catégories ont besoin d'un : 
  * Nom: Exemple `Procédés de réclame`
  * Groupe des administrateurs: Quel groupe administre Exemple `integrator-yverdon`
  * Type générique. Exemple : `Autres`. Ce type générique est utile lors de l'utilisation de l'application front. Une liste déterminée et finie de type existe afin de ne pas démultiplier les icônes et assurer une bonne lisibilité. Ce filtre disparaît à la fermeture de la session.
  * Mots-clefs: Mots clefs sans espaces, séparés par des virgules permettant de filtrer les types par l'url: https://geocity.ch/?typefilter=stationnement

### <a id="fields">1.3 Configuration des champs</a>

L'objet correspond à l'élément sur lequel l'action sera faite. Exemple : Si on a créé un type `Construction`, un objet pourrait être `maison, parking, piscine, etc...`.

Les objets ont besoin d'un :
  * Nom: Exemple `Ventilations ou climatisations`
  * Groupe des administrateurs: Quel groupe administre Exemple `integrator-yverdon`
  * Couche(s) WMS: URL pour la ou les couches WMS utiles à la saisie de la demande pour ce type d'objet
  * Ordre de(s) couche(s): Ordre de(s) la(les) couche(s) dans la carte. 1: au-dessus

### <a id="forms">1.4 Configurations des formulaires</a>

Cette étape correspond à l'association du **type** de l'**objet** et de l'**entité administrative**. Exemple `Construction de piscine sur Yverdon`. Cette étape comporte également le nom de `triplet`.

C'est lors de cette étape qu'on définit réellement le contenu du formulaire.

* Triplet
  * Catégorie de travaux : Sélectionner une des catégorie crées
  * Entités administrative: Sélectionner la ou les (en maintenant la touche Ctrl appuyée) entité(s) administratives
  * Communes : Sélectionner l'entité administrative crée
  * Public : Permets de choisir entre montrer à tout le monde, ou à certains utilisateurs/groupes qui auraient la permission de le voir. **Le groupe doit posséder la permission "Voir les demandes d'accès restreint"**
  * Demande soumise à des frais : Permets de rendre la demande payante
* Validation et nombre max.
  * Document de validation : Force le pilote à joindre un document de validation, lors de l'approbation et/ou le refus
  * Texte de validation par défaut : Défini le texte transmis au requérant lors de la validation de la demande
  * Désactiver la validation par les services : Permet d'avoir le workflow simplifié (pas besoin d'envoyer la demande en validation aux validateurs), le pilote peut directement classer (approuver ou refuser) la demande
  * Nombre maximum de demandes : Permet de bloquer le nombre de demande par formulaire, utile dans le cas d'inscription ou de réservation p. ex.
  * Autoriser le secrétariat à soumettre des demandes même si le nombre maximal est atteint : Utile dans le cas ou la limite est atteinte mais que le secrétariat doit quand même pouvoir soumettre une demande
* Planning et localisation
  * Peut avoir plusieurs plages : Si coché, le requérant voit un nouveau bouton dans le formulaire pour ajouter une nouvelle plage
  * Type de géométrie autorisés : Les différents types de géométries attendus, aucune géométrie est obligatoire mais ils peuvent également tous être sélectionnés
  * Avec période de temps : Permets de choisir la date de début et fin pour la demande de travaux
  * Délai de commencement : Nombre de jours, peut-être négatif afin d'autoriser des demandes rétroactives
* Directive 
  * Directive : Fichier **PDF**, dans lequel se trouvent toutes les directives correspondant au triplet
  * Description de la directive : Une brève description sur la directive
  * Autre information : Les informations complémentaires
* Prolongation
  * [Documentation complète](https://github.com/yverdon/geocity/wiki/Prolongations)


### <a id="fields2">1.5 Configuration des champs</a>

Permets de créer des champs à ajouter dans les formulaires (`triplets`) souhaités.

* Nom : Nom du champ. Exemple : `Hauteur`
* Exemple de donnée à saisir : L'exemple apparaît directement dans la case ou la donnée doit être tapée. Exemple : `450`
* Information complémentaire : L'information apparaît en dessous du champ, afin d'aider l'utilisateur. Exemple : `Prendre la mesure depuis le sol. Mesure en mètres`
* Type de caractéristique : Le type de donnée à saisir 
* Obligatoire : Si coché, celui-ci ne peut pas être laissé vide par l'utilisateur final
* Objets des travaux : Les triplets pour lesquels ces champs apparaîtront
* Afficher ce champs au grand public si la demande est publique: permet de diffuser la valeur du champs au grand public si l'événement / la demande est rendue publique par le pilote

#### Configurations spécifiques par types de champs

* Adresse
  * Stockage des coordonnées l'adresse dans la table géométrique: génère une géométrie à l'aide de l'API Swisstopo et la stocke comme si l'utilisateur 
avait saisi un point
  * Filtre additionnel pour la recherche d'adresse: permet de filtrer les résultats de la recherche d'adresse dans l'API Swisstopo
* Case à cocher
  * Envoi d'un email à des services à notifier si la case est cochée
* Choix multiple/simple
  * Valeurs à choix
* Fichier: demande à l'utilisateur de fournir un document (pdf/png/jpeg). Les documents PDF sont transformés en format image au chargement.
* Fichier à télécharger: fichier pouvant être download par l'utilisateur
* Texte
  * Nombre de lignes
* Nombre: valeurs numériques
* Text (Regex)
  * Pattern regex permettant de configurer des critères de validation avancés
* Titre
  * Simple texte mis en forme (h3) permettant de séparer visuellement les éléments du formulaire

#### Ordre de champs

L'ordre des champs dans le formulaire peut être définit par glisser-déposer dans la liste

### <a id="contacts">1.6 Configuration des contacts</a>

Permets de définir le type de contact pour chaque objet créer.
Pour ajouter plusieurs types de contact dans un seul objet, il faut créer plusieurs configurations qui font référence au même objet.

* Type de contact : Information complémentaire sur le contact
* Type de travaux : Pour quels objets ce contact s'applique
* Obligatoire : Définit si le contact est obligatoire ou s'il peut être laissé vide

### <a id="processing_fields">2.2 Configuration des champs de traitement des demandes</a>

À cette étape, l'intégrateur peut définir des champs textes qui devront être saisis par le service pilote (secrétariat)

Paramètres:
* Obligatoire ou facultatif
* Visible par l'auteur de la demande: apparaît ou pas dans le résumé affiché au requérant
* Éditable même après classement de la demande: Dans le flux usuel Geocity, une demande est verrouillée après classement. Mais certains champs de traitement peuvent rester modifiable par activation de cette coche.


### <a id="filters">5 Configuration des filtres</a>

* https://geocity.ch/?entityfilter=yverdon Entité à configurer au point 1.1
* https://geocity.ch/?typefilter=stationnement Type à configurer au point 1.2

Il est possible de combiner les filtres: https://geocity.ch/?entityfilter=yverdon&typefilter=stationnement

### <a id="webanon">🤿 6 Demandes anonymes</a>

Pour une demande anonyme, il faut sélectionner un seul formulaire. Le plus souvent, ceci se fait un travers d'un lien direct vers un formulaire. Celui-ci d'affiche à l'étape 1.4 dans la configuration du formulaire. 

![image](https://github.com/yverdon/geocity/assets/3356536/f3014db3-4269-4de3-8313-7260ab145d71)



Il faut ensuite configurer un filtre afin de n'arriver que sur un formulaire unique. Pour ce faire, 2 méthodes sont possibles:

1. Combiner un filtre sur l'entité et un filtre sur la catégorie

* À l'étape **1.1 Entités administratives**, définir un mot-clé (p. ex. `entitytag`)

* À l’étape **1.2 Catégories**, définir un mot-clé (de préférence unique), sur la catégorie devant être anonyme (p. ex. `typetag`)

* La demande est alors directement accessible à l'adresse: https://geocity.ch/?entityfilter=`entitytag`&typefilter=`typetag`

2. Configurer un filtre unique sur le formulaire

* À l'étape des formulaires, configurer le champs URL courte avec une valeur unique.
* La demande anonyme est alors directement accessible à l'adresse https://geocity.ch/submissions/anonymous/?form=URL_COURTE

![image](https://github.com/yverdon/geocity/assets/3356536/caa679c7-2846-4fd1-9815-b8ab5713b797)



⚠️ **Seul un formulaire par catégories est supporté pour les demandes anonymes** ⚠️



