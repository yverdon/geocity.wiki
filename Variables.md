# 🛠️ Description des variables d'environnement - Configuration de l'application

## Outils de développement

Mode développement, DOIT être à PROD en production

`ENV=DEV`

Mode debug, doit être à False en production

`DEBUG=True`

Installation des dépendances de développement

`DEV_DEPENDENCIES=true`

Effacer / Ne pas effacer le schéma public en développement lors de la génération des données de test

`CLEAR_PUBLIC_SCHEMA_ON_FIXTURIZE=true`

## Configuration générale de la composition docker

Port de l'application principale

`DJANGO_DOCKER_PORT=9095`

Port du serveur QGIS - :warning: NE JAMAIS EXPOSER À l'EXTERIEUR EN PRODUCTION

`QGISSERVER_DOCKER_PORT=9096`

Port du container de base de donnée - pour le développement

`POSTGRES_DOCKER_PORT=9097`

`STATIC_URL=/static/`

`PREFIX_URL=`

`PRIVATE_MEDIA_ROOT=/private_documents`

## Configuration des accès à la base de donnée Postgres

`PGDATABASE=geocity`

`PGUSER=geocity`

`PGPASSWORD=geocity`

`PGHOST=postgres`

`PGPORT=5432`

⚠️ DO GENERATE A CUSTOM KEY FOR PRODUCTION
`SECRET_KEY=blabla`

## Configuration du serveur SMTP

`EMAIL_HOST=mailhog`

`EMAIL_PORT=1025`

`EMAIL_HOST_USER=null`

`EMAIL_HOST_PASSWORD=null`

Définir TLS à False pour mailhog (boîte mail pour explorer les notifications en développement) ⚠️ BUT `true ` en production
`EMAIL_USE_TLS=false`


`EMAIL_TO_CONSOLE=true` : Ne pas envoyer les emails en développement mais de les afficher dans la console

`EMAIL_TO_CONSOLE=false` : Définir à `false` en production afin que les emails soient envoyés


`DEFAULT_FROM_EMAIL=your_noreply_email`

`GEOPORTAL_URL=your_geoportal_base_url`

`PAGINATE_BY=20` 

`STATIC_FILES_ABSOLUTE_PATH=/code/geomapshark/static`

`MIN_START_DELAY=2`

## Configuration de la carte

`OL_MAP_HEIGHT=500`

`WMTS_GETCAP=https://wmts.asit-asso.ch/wmts?request=GetCapabilities`

`WMTS_LAYER=asitvd.fond_cadastral`

`WMTS_GETCAP_ALTERNATIVE=https://wmts.geo.admin.ch/EPSG/2056/1.0.0/WMTSCapabilities.xml`

`WMTS_LAYER_ALTERNATIVE=ch.swisstopo.swissimage`

## Gestion des documents upload

Définition du volume de stockage sur l'hôte

`PRIVATE_DOCUMENTS_DIR=/path/to/local/folder`

`PRIVATE_DOCUMENTS_DIR=access_to_private_document_local`

## :warning: Sécurité et authentification

`ALLOWED_HOSTS=localhost,127.0.0.1,web`

`ALLOWED_CORS=http://localhost:3000,http://127.0.0.1`

`ENABLE_2FA=false`

`AUTH_PROVIDER_GEOMAPFISH_URL="your_geomapfish_url"`

`AUTH_PROVIDER_DOOTIX_URL="your_dootix_url"`

SESSION TIMEOUT IN SECONDS

`SESSION_COOKIE_AGE=3600`

SESSION_SAVE_EVERY_REQUEST reset timeout on each user request, if set to False, only SESSION_COOKIE_AGE applies

`SESSION_SAVE_EVERY_REQUEST=True`

SESSION_COOKIE_SAMESITE recommended options ('Lax' or 'Strict')

https://docs.djangoproject.com/en/3.2/ref/settings/session-cookie-samesite

`SESSION_COOKIE_SAMESITE='Strict'`

 Always make sure your proxy strips the HTTP_X_FORWARDED_PROTO header value before setting this value!
 (https://docs.djangoproject.com/en/3.2/ref/settings/secure-proxy-ssl-header)

`SECURE_PROXY_SSL_HEADER=HTTP_X_FORWARDED_PROTO,https`

LIMIT MAX CONNEXIONS ATTEMPTS

`AXES_FAILURE_LIMIT=5`

Lock out by combination of ip AND User

`AXES_LOCK_OUT_BY_COMBINATION_USER_AND_IP=True`

Number of hours of inactivity after which old failed login attempts will be cleared

`AXES_COOLOFF_TIME=2`

Limit requests on DRF. Note that this might impact the print service!

`DRF_THROTTLE_RATE_PERMITS_API='1000/day'`

`DRF_THROTTLE_RATE_EVENTS_API='100000/day'`

This allow access to the API with TokenAuthentication

`DRF_ALLOW_TOKENAUTHENTICATION=False`