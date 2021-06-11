# Intégrateur admin

## A quoi correspond le rôle intégrateur admin ?

Le rôle `intégrateur admin` s'apparente à un rôle d'administrateur, la différence avec un vrai administrateur est la portée à la quelle ses droits s'arrêtent. Un administrateur sera capable de voir tout ce qui existe dans l'application tandis qu'un `intégrateur admin` ne verra que son `entité administrative` ainsi que tout ce qui lui appartient. Pour posséder quelque chose il suffit de le créer dans l'`interface d'administration Geocity` à l'aide du compte `intégrateur admin`.

## Guide d'utilisation du rôle intégrateur admin



## Création d'un compte intégrateur admin

**L'utilisateur qui sera `intégrateur admin`, doit posséder un compte avant de suivre cette procédure.**

Pour créer un compte `intégrateur admin`, en premier lieu il faut se rendre sur l'`interface d'administration Geocity` et se connecter avec le compte `administrateur`.

Voici les différentes étapes pour avoir un `intégrateur admin` fonctionnel et prêt à l'usage.

### Groupes

Il est obligatoire de fournir un nom au groupe ainsi que de cocher `Intégrateur (accès à l'admin de django)`

En ce qui concerne le nom, la convention est de commencer par `Integrator` suivi de son `entité administrative`. Exemple `Integrator Yverdon, Integrator Vevey ...`

Les droits sont ajoutés automatiquement lorsqu'on indique que ce compte est un compte `Intégrateur`

### Utilisateurs

Sélectionner l'utilisateur qui sera `intégrateur admin`.
Dans la liste des groupes, sélectionner le groupe `intégrateur admin` précédemment créer.
Cocher `Statut équipe` afin de lui fournir l'accès à l'`interface d'administration Geocity`

### TLDR

* Groupes
  * Nom : `Integrator nom_de_l'entitée_administrative`
  * Intégrateur (accès à l'admin de django) : Cocher
* Utilisateurs -> Sélectionner celui qui sera `intégrateur admin`
  * Groupes : Ajouter le groupe `intégrateur admin`
  * Statut équipe : Cocher