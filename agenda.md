# Module agenda

## Pré-requis

Pour utiliser l'agenda, une configuration d'entité, form et champs est nécessaire dans geocity.
Les champs doivent avoir un api_name (`Nom dans l'API`) spécifiques, afin de correspondre à ceux définis dans le module agenda.

### Etape 1 : Entités administratives
Une entité administrative est nécessaire, il faudra définir un tag (`Mots-clés`).
Ce tag à pour but de filtrer le contenu visible dans l'application agenda mise en place.

Exemple : 
En mettant `sports` il est possible de récupérer que les demandes pour l'entité possédant ce tag.
Voici la configuration du component `<agenda-embed domain="sports" api-base-url="{{ api_root }}"></agenda-embed>`
Il est possible de n'indiquer aucun `domain`, ce qui affichera tous les formulaires possibles dans l'agenda






Using the agenda web component required a set of form fields that have specific api_names:

TODO: describe fields setup

For image optimization, a thumbor service should be set up on a server. It's not mandatory but strongly recommended. The service configuration is available here: [thumbor-service](https://gitlab.com/geocity/thumbor-config/)

The use of the thumbor service is activated in Geocity once the `THUMBOR_SERVICE_URL` is configured in admin.





