# Prolongations

## Activation de la fonction de prolongation

Pour un type de demande (1.4 Configuration type-objet-entité administrative) il est possible de configurer la durée de validité de la demande **en jours**. Celle-ci commence à partir de la date d'envoi. Si la fonction de rappel est activée, il faut introduire un délai de rappel **en jours**

![image](https://user-images.githubusercontent.com/3356536/162126898-4e876720-0404-4bf7-83a8-e7c859a344fe.png)


## Délai minimum pour l'octroi d'une permis / le traitement d'une demande

Pour les demandes avec période temporelle, il est possible de définir un délai minimum **en jours**. Dans le calendrier permettant d'introduire la période concernant une demande, les dates antérieures à aujourd'hui + x jours  sont bloquées. Pour une demandes combinant plusieurs configurations, la date la plus lointaine est retenue.

![image](https://user-images.githubusercontent.com/3356536/162127156-01d98e93-e7af-446d-80f3-5e13a4867f19.png)


## Déclenchement des notifications de rappel


Afin de gérer les tâches planifiées nous utilisons l'extension (https://github.com/Tivix/django-cron). Le script à exécuter est défini dans le fichier permits/cron.py

Afin de le faire fonctionner sur une instance, modifier la ligne suivante selon l'exemple et ajouter le au crontab:

*/10 * * * * <path_to_manage.py>/manage.py runcrons >/dev/null 2>&1


## Tests des tâches automatiques:

The reminder is a function of today's date, the end date of WOTs included on the permit and their days_before_reminder.

    Fixturize the DB
    Logged as secretariat-yverdon:
    Go to http://localhost:9095/permit-requests/5/
    Click on the "Prolongation" tab, input a date exactly 10 days from now and
    Approve it!
    If you want, it can be done for more than one permit.

Now, from the Docker container, run:

./manage.py runcrons

    You will see the message: "The permit expiration reminder Cronjob finished successfully"
    Go to http://localhost:8025/
    For each of the permits you just set the prolongation date in 10 days, You will see the email reminder corresponding to the template Email 2.
