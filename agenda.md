# Module agenda

## Intégration du module JS dans une page html (externe)

### Sources 

Plusieurs sources sont disponibles pour obtenir le web component

Servi par votre instance Geocity préférée:

`<script type="module" src="<geocity isntance URL>/static/agenda-embed/node_modules/%40geocity/agenda-embed/dist/agenda-embed.js"></script>`

unpkg.com

`<script type="module" src="https://unpkg.com/@geocity/agenda-embed"></script>`

cdn.jsdelivr.net

`<script type="module" src="https://cdn.jsdelivr.net/npm/@geocity/agenda-embed"></script>`

### Configuration du web component

Se référer à documentation du [web component:](https://gitlab.com/geocity/agenda-embed#usage)

## Configuration Geocity

⚠️ **Pour utiliser l'agenda, une configuration spécifique d'entité, catégorie, formulaire et champs est nécessaire dans geocity.**

💡 Les champs doivent avoir un `api_name `(Nom dans l'API) spécifiques, afin de correspondre à ceux définis dans le module agenda. [Voir l'étape 4](https://github.com/yverdon/geocity/wiki/agenda/_edit#etape-4--champs)

### Etape 1 : Entités administratives

Une entité administrative est nécessaire, il faudra définir un tag (`Mots-clés`).

Ce tag à pour but de filtrer le contenu visible dans l'application agenda mise en place.

Exemple : 
En mettant `sports` il est possible de n'afficher que les demandes pour l'entité possédant ce tag, défini dans le site hébergeant le web component "agenda-embed".


### Etape 2 : Catégories

Une catégorie doit être crée, afin de pouvoir y mettre un formulaire


### Etape 3 : Formulaires

Le formulaire doit avoir la configuration suivante :
- Formulaire public : Aucune importance
- Agenda > Visible dans l'agenda : Coché
- Posséder des champs


### Etape 4 : Champs

Les champs doivent avoir `Information publique` de coché pour apparaître dans l'agenda.

`Visible dans l'API light` permet de définir les champs visibles dans la page principale de l'agenda (liste des demandes).

`Filtre pour API` peut s'utiliser sur les champs à `choix simple` ou `choix multiple`. Ceux-ci permettent de filtrer sur les demandes de manière dynamique. 

⚠️ **Pour limiter le nombre de filtres, il est important de se coordonner avec les différents services affichés au sein de son agenda. Ceci afin de réduire au mieux le nombre de filtres et éviter les doublons** ⚠️ 

L'agenda doit disposer des champs suivants en tant qu'api_name (`Nom dans l'API`):

| api_name           | Visible dans l'API ligh | Information publique | Filtre pour API |
| :----------------- | :---------------------: | :------------------: | :-------------: |
| title              |          True           |        True          |     False       |
| location           |          True           |        True          |     False       |
| poster             |          True           |        True          |     False       |
| location_details   |         False           |        True          |     False       |
| summary            |         False           |        True          |     False       |
| pricing            |         False           |        True          |     False       |
| website            |         False           |        True          |     False       |
| schedule           |         False           |        True          |     False       |
| organizer_address  |         False           |        True          |     False       |
| organizer_phone    |         False           |        True          |     False       |
| organizer_email    |         False           |        True          |     False       |
| organizer_website  |         False           |        True          |     False       |

Le choix des noms ainsi que de la configuration des filtres est libre.


### Etape 5 : Rendre une demande visible en tant que pilote

Publication agenda : Oui

Ne pas oublier d'envoyer pour validation afin de permettre aux autres services d'également afficher l'événement dans leurs agendas

Le statut de la demande doit être : 
- Envoyée, en attente de traitement
- En traitement
- En validation
- Approuvée
- Réceptionnée
- Consultation publique en cours


### Etape 6 : Rendre une demande visible en tant que validateur

Le validateur doit faire partie du groupe pilote pour sa propre entité.

Approuvé une demande dans l'onglet de validation. Si celui-ci n'apparaît pas, il faut contacter le pilote de la demande afin d'envoyer en validation.

Exemple : 
**Sports**, **culture** et **communication** ont chacun une **entité administrative**. 
**Communication** veut reprendre une demande de **culture** ou **sports**.
Un utilisateur sera :
- **Pilote** pour **communication**
- **Validateur** pour **sports**
- **Validateur** pour **culture**

Lorsque celui-ci valide une demande de formulaire **agenda** d'un autre service, celui-ci apparaîtra automatiquement dans l'agenda de **communication**

## Service de redimensionnement d'image (optionnel)

Pour optimiser les images, un service thumbor devrait être mis en place sur le serveur. Ce n'est pas obligatoire mais fortement recommandé. Le service de configuration est disponbile ici : [thumbor-service](https://gitlab.com/geocity/thumbor-config/)

Pour activer l'utilisation de thumbor, le fichier des variables d'environnement doit être adapté:

Pour utiliser un service thumbor présent sur le même hôte et non exposé sur Internet

`COMPOSE_FILE=docker-compose.yml:docker-compose.thumbor.yml`

Pour que Geocity utilise ce service

`USE_THUMBOR=true`

Pour configurer l'URL du service à utiliser

`THUMBOR_SERVICE_URL="http://nginx-proxy"`



