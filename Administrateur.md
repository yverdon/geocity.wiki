# ✏️ Administrateur

## À quoi correspond le rôle administrateur ?

Un administrateur sera capable de voir tout ce qui existe dans l'application.

## Guide d'utilisation du rôle administrateur

Se connecter à l'interface d'administration de Geocity via le menu en haut à droite ou en mettant `/admin` derrière l'URL du site https://geocity.ch/admin.

**Groupes**

Il faut en premier lieu définir un nom de groupe intégrateur, pour mieux se retrouver en cas de forte croissance, il est préférable de terminer le nom par `integrator` devant le nom du `partenaire`. Exemple : `integrator-ecublens`.

* Nom: integrator-_partenaire_
* Permissions:
* Description: Intégrateur _Écublens (VD)_
* Validateur: décoché
* Sélectionné par défaut pour les validations: décoché
* Secrétariat: décoché
* Entité administrative: _Écublens (VD)_-Entité de l'intégrateur
* Intégrateur responsable: 0
* Intégrateur (accès à l'admin de django): coché
* 2FA obligatoire:
* Domaine d'emails visibles pour l'intégrateur: _ecublens.ch_
* Emails complets visibles pour l'intégrateur: _prenom.nom@gmail.com_

## Permissions des groupes pouvant être définies par l'intégrateur

1. **Traiter les demandes de permis:** permet au membre de groupe de saisir des informations à l'étape "traitement" et de changer le status de la demande
1. **Classer les demandes de permis:** approuver/refuser de façon définitive une demande en tant que pilote
1. **Valider les demandes de permis:** approuver/refuser une demande en tant que validateur
1. **Éditer les demandes de permis:** modifier une demande de permis, tant qu'elle n'est pas approuvée/refusée de façon définitive

**Utilisateur**
L'administrateur ne donne des droits qu'à l'intégrateur. L'intégrateur donne les droits spécifiques ensuite.

* Actif: à cocher
* Statut équipe: à cocher
* Groupes: integrator-_ecublens_
* Permissions de l'utilisateur:

**Access attempts** ou  **Access logs**
A supprimer si trop de connection

**Config**
Pour gérer certains aspects de la configuration

**TOTP devices**
Supprimer le TOTP device de l'utilisateur pour remettre à zéro l'accès 2FA (exemple: un utilisateur à perdu sa configuration de double authentification)

## Outils d'administration et de gestion

### Plusieurs scripts de gestion sont à disposition et s'utilisent avec la commande 

```docker-compose exec web python manage.py <nom_de_la_commande>```

Commandes:
- ```cleanup_anonymous_requests``` : suppression des demandes anonymes restées à l'état de brouillon
- ```create_anonymous_users```: création de l'utilisateur anonyme pour une entité administrative données
- ```fixturize_demo```: création des données de démonstration / développpement ⚠️ NE JAMAIS LANCER CETTE COMMANDE EN PRODUCTION ⚠️ 
- ```update_integrator_permissions```: mise à jour des permissions des intégrateurs existants, à utiliser en cas de modification de cette liste dans le code du projet

### Libérer un compte utilisateur bloqué suite à un trop grand nombre de tentatives de connexion

Dans l'interface d'administration, un compte peut être libéré dans la page "Axes attemp". Il suffit de supprimer l'élément bloqué.

![image](https://user-images.githubusercontent.com/3356536/224639534-fca5a598-90b3-4025-bdab-8a55c866922b.png)



