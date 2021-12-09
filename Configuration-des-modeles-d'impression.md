# Création d'un projet QGIS avec les données geocity

## 1. Ajouter les source OAPIF (aka WFS3) dans un nouveau projet

### 1.1 Configurer oAuth afin de pouvoir accéder aux données

Attention: en cas d'échec de l'authentification, QGIS doit être fermé et ouvert à nouveau

## 1.2 Ajouter les couches permits, permits_point, permits_line, permits_poly

*Les noms des couches geocity sont fixés et ne doivent pas être modifiés dans le projet QGIS**

## 1.3 Créer des couches virtuelles afin de définir la clef primaire indispensable pour l'impression.

**Les noms de ces couches sont fixés et ne doivent pas être modifiés et les expressions ci-dessous sont à respecter scrupuleusement**

**permits_v**

Requête: `select * from permits;`

Colonne d'identifiant unique: `permit_request_id`


**permits_point_v**

Requête: `select permit_request_id, geometry from permits_point union all select null, null;`

Colonne d'identifiant unique: `permit_request_id`

**permits_line_v**

Requête: `select permit_request_id, geometry from permits_line union all select null, null;`

Colonne d'identifiant unique: `permit_request_id`

**permits_poly_v**

Requête: `select permit_request_id, geometry from permits_poly union all select null, null;`

Colonne d'identifiant unique: `permit_request_id`


**Pour toutes ces couches définir le CRS à `EPSG:2056` et s'assurer que le CRS du projet est également à `EPSG:2056`**
