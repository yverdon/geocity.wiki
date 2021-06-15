# Structure de l'API (enpoint) Geojson /rest/permits

## Format: Geojson avec CRS & ID

### Type de géométrie

L'API retourne un Geojson avec les propriété globales suivantes. Celui-ci n'est ne correspond pas à la norme geojson car il préciser un CRS. Néanmoins, cet élément permet ensuite à QGIS de connaître automatiquement le système de projection ce qui simplifie la mise en place.

```
"type": "FeatureCollection",
    "crs": {
        "type": "name",
        "properties": {
            "name": "urn:ogc:def:crs:EPSG::2056"
        }
    },
```

Il est possible de filter les entités pour l'un ou l'autre des types: `geom_type=lines | points | polygons`

Les géométries sont toujours de type multiple




Si le type de géométrie n'est pas précisé dans les paramètres de la requête, les géométries associées au permis sont aggrégées à l'aide de la fonction PostGIS `ST_SetSRID(ST_Extent(geom, 2056)`

Si le seul type de géométrie est de type point pour un permis donné, st_extent retournera une géométrie de type point. Si plusieurs types de géométrie sont possibles, il peut alors se produire logiquement la cas où l'API retournera pour certains permis une géométrie de type polygone et pour d'autres des points. Il faudra alors traiter ce cas particulier dans QGIS, vraisemblablement à l'aide de couche virtuelles créant un buffer et une union entre les couches.

Pour en savoir plus: [doc postgis st_extent](https://postgis.net/docs/ST_Extent.html)

## Propriétés

Un niveau hiérarchique est conservé par rapport au modèle de l'application, les groupes suivants sont ainsi définis:

### 




