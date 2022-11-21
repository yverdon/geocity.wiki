18.11.2022

# Suite à la refonte du modèle de données, les éléments suivants doivent être adaptés pour les utilisateurs de l'API

## Anciennes URLs:

    "permits": "http://localhost:9095/wfs3/collections/permits/items",
    "permits_point": "http://localhost:9095/rest/permits",
    "permits_point": "http://localhost:9095/rest/permits_point/",
    "permits_line": "http://localhost:9095/rest/permits_line/",
    "permits_poly": "http://localhost:9095/rest/permits_poly/",
    "permits_details": "http://localhost:9095/rest/permits_details/"

## Nouvelles URLs

    "submissions": "http://localhost:9095/wfs3/collections/submissions/items",
    "submissions_point": "http://localhost:9095/rest/submissions",
    "submissions_point": "http://localhost:9095/rest/submissions_point/",
    "submissions_line": "http://localhost:9095/rest/submissions_line/",
    "submissions_poly": "http://localhost:9095/rest/submissions_poly/",
    "submissions_details": "http://localhost:9095/rest/submissions_details/"

## Les filtres sur les URLs sont également modifiés

* `works_object_type` -> `form`
* `permit_request_id` -> `submission_id`

# Modèles d'impressions 

* Les modèles d'impression QGIS personnalisées doivent être adaptés en conséquences des modifications listées ci-dessus
* Les blocs de paragraphes personnalisés doivent également être adaptés (documentation suivra)



