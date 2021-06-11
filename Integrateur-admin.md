# Intégrateur admin

## A quoi correspond le rôle intégrateur admin ?

Le rôle `intégrateur admin` s'apparente à un rôle d'administrateur, la différence avec un vrai administrateur est la portée à la quelle ses droits s'arrêtent. Un administrateur sera capable de voir tout ce qui existe dans l'application tandis qu'un `intégrateur admin` ne verra que son `entité administrative` ainsi que tout ce qui lui appartient. Pour posséder quelque chose il suffit de le créer dans l'`interface d'administration Geocity` à l'aide du compte `intégrateur admin`.

## Guide d'utilisation du rôle intégrateur admin

Se connecter à l'`interface d'administration Geocity` en mettant `/admin` devant l'URL du site.

Voici les différentes étapes pour avoir une entité administrative prête à l'usage.

### Posséder des groupes et des utilisateurs

Toute entité administrative à besoin d'un ou plusieurs groupes, tels que les validateurs, secrétariat, divers services, etc..

Les `validateurs` permettent de valider les requêtes faites par les utilisateurs de votre `entité administrative`.

On commencera donc par créer le seul groupe réellement nécessaire, qui est celui des `validateurs` et y ajouter un/des utilisateur(s).

#### Groupes

Il faut en premier lieu définir un nom de groupe, puisqu'il s'agit d'un `Validateur`, pour mieux se retrouver en cas de forte croissance au sein de l'entité administrative, il est préférable de commencer le nom par `Validateur` suivi du nom de l'entité administrative. Exemple : `Validateur Yverdon`

Il faut maintenant indiquer que ce groupe est un `Validateur`, afin d'y parvenir il suffit de cocher `Validateur`

**TODO: A quoi sert réellement "Sélectionné par défaut pour les validations"**

Maintenant que le groupe existe, il faut y ajouter des utilisateurs

#### Utilisateurs

C'est à l'utilisateur de créer son propre compte. Cette page n'affiche que les utilisateurs qui n'appartiennent à aucun groupe ou à ceux crées par l'`intégrateur admin`.

Sélectionner un à un les utilisateurs que vous souhaitez définir en tant que `validateurs`

Dans le section `Groupes` après avoir cliquer sur l'utilisateur, il suffit de faire basculer le groupe `Validateur votre_entité_administrative` sur la droite.

Vous possédez maintenant des personnes capables de valider des demandes au sein de votre `entité administrative`. On peut donc procéder à la création de celle-ci

### 1.1 Configuration de l'entité administrative (commune, organisation)

L'entité administrative à besoin d'un(e): 
  * Nom. Exemple : `Yverdon`
  * Numéro OFS, mettre 0 **TODO: Pourquoi 0 par default ? ça correspond à quoi ? ce paramètre est-il important ?**
  * Géométrie. Celle-ci définit le lieu dans le quel les utilisateurs finaux pourront créer leur demande 

### 1.2 Configuration des types

Les types correspondent aux types de demande que les utilisateurs finaux pourront faire. Example `Construction, Démolition, Procédés de réclame, Demande de subvention, etc...`

Les types ont besoin d'un : 
  * Nom. Exemple `Procédés de réclame`
  * Type générique. Exemple : `Autres`

**TODO: Expliquer a quoi correspond les types génériques**

Les différents types génériques :
  * Chantier
  * Construction
  * Événement sportif
  * Événement culturel
  * Événement commercial
  * Dispositif de police

### 1.3 Configuration des objets

### 1.4 Configurations type-objet-entité administrative

### 1.5 Configuration des champs

### 1.6 Configuration des contacts

### 2.2 Configuration des champs de traitement des demandes

---

## Création d'un compte intégrateur admin

**L'utilisateur qui sera `intégrateur admin`, doit posséder un compte avant de suivre cette procédure.**

Pour créer un compte `intégrateur admin`, en premier lieu il faut se rendre sur l'`interface d'administration Geocity` et se connecter avec le compte `administrateur`.

Voici les différentes étapes pour avoir un `intégrateur admin` fonctionnel et prêt à l'usage.

### Groupes

Il est obligatoire de fournir un nom au groupe ainsi que de cocher `Intégrateur (accès à l'admin de django)`

En ce qui concerne le nom, la convention est de commencer par `Integrator` suivi de son `entité administrative`. Exemple `Integrator Yverdon`

Les droits sont ajoutés automatiquement lorsqu'on indique que ce compte est un compte `Intégrateur`

### Utilisateurs

Sélectionner l'utilisateur qui sera `intégrateur admin`.
Dans la liste des groupes, sélectionner le groupe `intégrateur admin` précédemment créer.
Cocher `Statut équipe` afin de lui fournir l'accès à l'`interface d'administration Geocity`

---

### TLDR

* Groupes
  * Nom : `Integrator nom_de_l'entité_administrative`
  * Intégrateur (accès à l'admin de django) : Cocher
* Utilisateurs -> Sélectionner celui qui sera `intégrateur admin`
  * Groupes : Ajouter le groupe `intégrateur admin`
  * Statut équipe : Cocher