# Les rôles dans Geocity

## Cloisonnement de l'information

Les rôles dans Geocity sont centraux dans le cloisonnement de l'information, tel qu'illustré ci-dessous


![illustration drawio](https://user-images.githubusercontent.com/3356536/208853627-9662e6ca-f281-4f04-8ace-1f4706116f85.png)


## Utilisateur

L'utilisateur correspond à une personne s'étant créé un compte dans le formulaire d'inscription de Geocity. Il ne voit que les demandes le concernant.

## Secrétariat (=Pilote)

Un utilisateur peut être associé à un groupe disposant des droits "Secrétariat". Ce groupe est associé à une entité administrative. Ainsi les demandes adressées à cette entité lui sont notifiées et il dispose des droits nécessaires au traitement de la demande. Il voit toutes les demandes (hormis les brouillons) adressées à son entité.
![image](https://user-images.githubusercontent.com/3356536/208852931-70275b03-5797-413b-962a-68be7d7bacd9.png)


5 permissions peuvent lui être octroyées:

1. Traiter les demandes: permet de saisir les informations de traitement
1. Modifier les demandes: permet de modifier les demandes tant que leur status le permet
1. Classer les demandes: approuver ou refuser définitivement une demande
1. Valider les demandes: dans le cas où le secrétariat est également validateur, cas rare et très particulier
1. Voir les demandes d'accès restreint: pouvoir saisir des formulaires qui ne sont pas visible par les utilisateurs standards


## Validateur

Un utilisateur peut être associé à un groupe disposant des droits "Validateur". Ce groupe est associé à une entité administrative. Le groupe auquel il appartient peut être sélectionné par le secrétariat en vue d'obtenir une validation de sa part.

![image](https://user-images.githubusercontent.com/3356536/208853031-af7f8c7d-496e-4107-a3bc-7bc9d8371f85.png)

## Intégrateur

L'intégrateur a accès à un sous-ensemble de l'interface d'administration afin de lui permettre de mettre en place des formulaires.

Voir la documentation: [🛠️ Guide de l'intégrateur](./Intégrateur)

