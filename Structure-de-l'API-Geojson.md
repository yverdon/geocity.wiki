# Structure de l'API (enpoint) Geojson /rest/permits

## Format: Geojson avec CRS & ID

### Type de géométrie

Si le type de géométrie n'est pas précisé dans les paramètres de la requête, les géométries associées au permis sont aggrégées à l'aide de la fonction PostGIS `ST_SetSRID(ST_Extent(geom, 2056)`

## Correspondance entre les étapes du formulaire et les différents blocs

