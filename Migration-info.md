18.11.2022

# Suite à la refonte du modèle de données, les éléments suivants doivent être adaptés pour les utilisateurs de l'API

## Anciennes URLs:
    "events": "http://localhost:9095/rest/events/",
    "submissions": "http://localhost:9095/wfs3/collections/submissions/items",
    "submissions_point": "http://localhost:9095/rest/submissions_point/",
    "submissions_line": "http://localhost:9095/rest/submissions_line/",
    "submissions_poly": "http://localhost:9095/rest/submissions_poly/",
    "submissions_details": "http://localhost:9095/rest/submissions_details/"

## Nouvelles URLs

    "events": "http://localhost:9095/rest/events/",
    "submissions": "http://localhost:9095/wfs3/collections/submissions/items",
    "submissions_point": "http://localhost:9095/rest/submissions_point/",
    "submissions_line": "http://localhost:9095/rest/submissions_line/",
    "submissions_poly": "http://localhost:9095/rest/submissions_poly/",
    "submissions_details": "http://localhost:9095/rest/submissions_details/"

## Les filtres sur des différentes URLs sont également modifiées

* "works_object_type" -> "form"
* "permit_request_id" -> "submission_id"

# Modèles d'impressions 

* Les éventuels modèles d'impression QGIS personnalisées doivent être adaptés en conséquences des modifications listées ci-dessus
* Les blocs de paragraphes personnalisés doivent également être adaptés (documentation suivra)



