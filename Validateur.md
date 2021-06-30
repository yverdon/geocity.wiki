# Validateur

## À quoi correspond le rôle intégrateur validateur ?

Le rôle `validateur` permet de valider une demande faite par un utilisateur d'une `commune/entité administrative`. Une `entité administrative` peut avoir plusieurs validateurs, dans quel cas il faudra l'approbation de tous les validateurs pour que la demande de l'utilisateur soit validée.

## Guide d'utilisation du rôle validateur

Se rendre sur `Geocity` sur la liste des requêtes en étant connecté à un compte validateur.

[[images/validator/see_requests.PNG]]

Sur celle-ci un petit logo `œil` est disponible, ce qui permet d'arriver à l'interface de validation.

Deux types d'actions sont disponibles à cette étape, `Traiter` ou `Envoyer pour validation`.

`Traiter` permet d'indiquer le statut actuel et peut également demander à l'utilisateur de fournir des données supplémentaires à l'aide du statut `Demande de compléments`.
`Envoyer pour validation` fait avancer dans la requête de l'utilisateur, celle-ci attendra l'approbation des services cochés. Il est préférable de corriger la demande avant de l'envoyer pour la validation.

[[images/validator/action_process.PNG]]
[[images/validator/action_send_validation.PNG]]

Après la demande de validation, une nouvelle catégorie apparaît `Valider`, la validation doit être faite au travers de cette fenêtre.

[[images/validator/action_validate.PNG]]

Lorsque tous les services ont validé la demande, celle-ci peut-être classée et tout le flux d'une demande est terminé.

[[images/validator/action_classify.PNG]]

---

## Création d'un groupe `Validateur` en tant qu'`Intégrateur admin`

* Groupes
  * Nom : `Validateur nom_de_l'entité_administrative`
  * Validateur : Cocher
  * Entité administrative : `nom_de_l'entité_administrative` (pour lequel le groupe sera validateur)
* Après la création du groupe, retourner sur ce même groupe
  * Permissions : Toutes les ajouter
* Utilisateur : Sélectionner ceux qui doivent être validateurs et leurs rajouter le groupe précédemment créer

