# 🔐 Configuration de l'authentification avec OAuth

# oAuth avec QGIS

## ⚠️ Problèmes courants ⚠️ 
- **Ne pas copier les informations depuis https://geocity.ch/admin/oauth2_provider/application/ car elles sont cryptées !**

## Enregister une application externe

- Aller sur : <https://geocity.ch/oauth/applications/register/>
  - Name : `${YOUR_APP_NAME}`
  - Cliend id -> **Keep it**, you will need it later
  - Client secret -> **Keep it**, you will need it later
  - Client type : Confidential
  - Authorization grant type : Authorization code
  - Redirect uris : <http://127.0.0.1:8080/>
  - Algorithm : HMAC with SHA-2 256

⚠️ ASSUREZ-VOUS QUE VOTRE PAR-FEU EST OUVERT POUR LE PORT DE LA REDIRECTION ⚠️ 

## Se connecter avec QGIS

- Ajouter une couche WFS  
![image](https://user-images.githubusercontent.com/3356536/176132588-910191a3-ed9d-4351-900c-b41101245a00.png)

![image](https://user-images.githubusercontent.com/3356536/176132897-7329ea18-48fb-4567-930c-d989422e38bb.png)

  - Définir un nom
  - Définir l'URL de la ressource (exemple <https://geocity.ch/wfs3/>). Vous pouvez éventuellement préfiltrer les sources de données par en ajoutant `/?works_object_type=<xxx>` à la fin de l'URL

- Créer une nouvelle configuration d'authentification

![image](https://user-images.githubusercontent.com/3356536/176133503-c6711137-17c9-46d7-a488-3806c1c7ffda.png)

⚠️  **MODIFIER SON ID EN** `geocity ` **SINON L'IMPRESSION DE LA CARTE NE FONCTIONNERA PAS** ⚠️ 

![image](https://user-images.githubusercontent.com/3356536/176133838-9aa76129-8b9f-4582-80a4-19e4fe8362db.png)


  - Saisir les informations suivantes
    - Set a description
    - Set the request URL (example <https://geocity.ch/oauth/authorize/>)
    - Set the token URL (example <https://geocity.ch/oauth/token/>) **Note the trailing `/`**
    - Set the refresh token URL (example <https://geocity.ch/oauth/token/>)
    - Set the port for redirect URL to 8080
    - Set the client ID
    - Set the client secret
![image](https://user-images.githubusercontent.com/36194606/170271882-3bd783d6-0c28-4512-8812-c1ee7e048691.png)

- Connect to this server
  - A new web page will open and will ask
    - To login to Geocity
    - To authorize QGIS to access Geocity features
- Add the permits layers
  - Set the layer CRS to `EPSG:2056` before adding it to the map (also the project if not already the case)

## Other sources

Camptocamp have their own documentation for OAuth2 with QGIS, [here](https://camptocamp.github.io/c2cgeoportal/master/integrator/authentication_oauth2.html?highlight=oauth2).


# OAuth2, use bearer token to access to the api

## Register an extern app

If you aren't logged, the link will ask you to login, if you're already logged, be sure to be logged with the account who has the permission to see the `/rest/permits`.

- Go to : <https://geocity.ch/oauth/applications/register/>
  - Name : `${YOUR_APP_NAME}`
  - Cliend id -> **Keep it**, you will need it later
  - Client secret -> **Keep it**, you will need it later
  - Client type : Confidential
  - Authorization grant type : Authorization code
  - Redirect uris : <https://geocity.ch/noexist/callback>
  - Algorithm : HMAC with SHA-2 256

---

## Connect to the new extern app

- Go to : <https://geocity.ch/oauth/authorize/?response_type=code&client_id=${CLIENT_ID}>
  - Click on "Authorize"
  - An HTTP 404 is expected here, cause redirect URL doesn't exist
  - **Keep the code** in 404 url, `code=......`

**This step can be repeated every time you need a new token for a new user**

---

## Get access token

Here you can use an API Client, like [Insomnia](https://insomnia.rest/), [Postman](https://www.postman.com/), [hoppscotch](https://hoppscotch.io/). Use your favorite programming language or simply with a terminal.

If you want to use the following curl in a API Client, simply use `Form URL Encoded`, the `Body` tab will be replaced by `Form` tab and the header `Content-Type: application/x-www-form-urlencoded` will automatically appear. For each `-H` write the content in `Header` tab. For each `-d` write the content in `Form` tab and for the `Bearer token`, under the `Auth` tab you can select `Bearer` and simply give the `access_token`.

- Multiline advice for curl requests :
  - `^` is for windows
  - `\` is for linux

```bash
    curl -X POST ^
    -H "Cache-Control: no-cache" ^
    -H "Content-Type: application/x-www-form-urlencoded" ^
    "https://geocity.ch/oauth/token/" ^
    -d "client_id=${ID}" ^
    -d "client_secret=${SECRET}" ^
    -d "code=${CODE}" ^
    -d "redirect_uri=https://geocity.ch/noexist/callback" ^
    -d "grant_type=authorization_code"
```

- Copy the response. Here is an example :

```json
{
  "access_token": "JlR0B5PxLg4IZjS6EYDdvnoVEFpTG8",
  "expires_in": 36000,
  "token_type": "Bearer",
  "scope": "read write",
  "refresh_token": "ELSajrfZX8ddCqbjLKMzObm5Gnbjxj"
}
```

- If you've an `invalid_grant` error, you took too much time, just repeat the step [Connect to the new extern app](#Connect-to-the-new-extern-app)

```json
{
  "error": "invalid_grant"
}
```


---

## Access to the ressource with the token

- User curl with access token to get access to the resource

```bash
    curl ^
    -H "Authorization: Bearer ${ACCESS_TOKEN}" ^
    -X GET https://geocity.ch/rest/permits/
```

Or (not the best practice, but usefull to get a ressource in QGIS with a `vector layer`)

```bash
    curl -X GET https://geocity.ch/rest/permits/?access_token=${ACCESS_TOKEN}
```

---

## Refresh the token

```bash
    curl -X POST ^
    -H "Cache-Control: no-cache" ^
    -H "Content-Type: application/x-www-form-urlencoded" ^
    "https://geocity.ch/oauth/token/" ^
    -d "client_id=${ID}" ^
    -d "client_secret=${SECRET}" ^
    -d "refresh_token=${REFRESH_TOKEN}" ^
    -d "grant_type=refresh_token"
```
