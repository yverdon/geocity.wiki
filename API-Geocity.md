🌐  Architecture logicielle

# Protocoles

1. REST (geojson), readonly: [DRF](https://www.django-rest-framework.org/)
1. OGC OAPIF (WFS3), readonly: [consulter la norme](https://ogcapi.ogc.org/)

# Authentification

**:warning: Seuls les réseaux et les ip autorisées peuvent accéder à l'API. Ceci doit être configuré par l'administrateur de la plateforme dans les variables `IP_WHITELIST `et `NETWORK_WHITELIST`.**

**L’authentification par les logiciels clients peut se faire selon les protocoles suivants:**
* [oAuth2](https://github.com/yverdon/geocity/wiki/OAuth-configuration) actif par défaut
* [Authentification par Token](https://www.django-rest-framework.org/api-guide/authentication/#tokenauthentication) si activé par l'administrateur de la solution dans les [variables d'environnement :wrench:](https://github.com/yverdon/geocity/wiki/OAuth-configuration) via la variable 
`DRF_ALLOW_TOKENAUTHENTICATION=True`

**Une fois cette fonctionnalité activée les token sont gérés dans l'interface d'administration**

Pour accéder aux données de l'API à l'aide d'un token, il suffit de le définir dans le header de la requête, d'après l'exemple DRF:

`curl -X GET http://127.0.0.1:8000/api/example/ -H 'Authorization: Token 9944b09199c62bcf9418ad846dd0e4bbdfc6ee4b'`

Dans les préférences de QGIS (/Options/Authentification 🔒) nous suggérons définir geocity comme ID de la configuration oAuth afin d'assurer une compatibilité immédiate avec les projets d'exemple en cas de besoin ultérieur

# Throttling - Limitation du nombre de requêtes autorisées par unité de temps

Les limitations se configurent dans les [variables d'environnement :wrench:](https://github.com/yverdon/geocity/wiki/OAuth-configuration). Le taux peut être défini pour chaque endpoint:

`DRF_THROTTLE_RATE_PERMITS_API='1000/day'`

`DRF_THROTTLE_RATE_EVENTS_API='100000/day'`

:warning: Ces limitations peuvent impacter le service d'impression!

[Documentation complète DRF](https://www.django-rest-framework.org/api-guide/throttling/)

# Permit Request List

## Permit request endpoint Usage:

1. `/rest/permits/?permit_request_id=1`

2. `/rest/permits/?works_object_type=1`

3. `/rest/permits/?status=0`


### Notes:
1. For works objects types that do not have geometry, the returned geometry is a 2x2 square around the centroid of the administrative entity geometry. This endpoint does not filter out items without geometry.
2. For works objects types that have only point geometry, the returned geometry is a polygon of 2 x 2 meters

### This endpoint is mainly designed for atlas print generation with QGIS Server


## Single geometry endpoints (MultiPoint/MultiLine/MultiPolygon)

The attributes are the same, but features are filtered out by geometry type

1. Points: `/rest/permits_point/`

2. Lines: `/rest/permits_line/`

3. Polygons: `/rest/permits_polygon/`


# Permit Request Geo Time List

Cet endpoint retourne les données spatio-temporelles de tous les type de multi-géométries et certaines demandes peuvent être rendues public par le backoffice

Il est exploité avant tout par l'application tout public [Geocity front](github.com/yverdon/geocity_front)



