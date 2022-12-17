## Introduction

Dans la page `admin`, au niveau du `1.4 Formulaire`, l'intégrateur/administrateur peut activer le **paiement en ligne** à l'aide des onglets "Paiement" et "Tarifs". En activant cette option, un formulaire de sélection de **tarif** est ajouté lors de l'étape **Détails** de la soumission d'un formulaire. A la fin du remplissage de la demande, l'utilisateur est redirigé sur le **processeur de paiement** afin de payer le tarif sélectionné. Une fois la demande payée, elle est "Envoyée, en attente de traitement".

Pour l'instant, le processeur de paiement supporté est: **PostFinance Checkout**

## Mise en place du paiement sur un formulaire

### Création des modèles d'impressions pour la génération de documents (facture/remboursement)

1. En tant qu'administrateur système, lancer la commande `python manage.py add_payment_reports`
2. Dans l'admin Django, se rendre sur `3.2 Catégories de document`
3. Pour la **facture**: créér une **catégorie de document** avec au moins un enfant (**type de document**), lié au formulaire ciblé par le paiement
4. Pour la **remboursement**: créér **une catégorie de document** avec au moins un enfant (**type de document**), lié au formulaire ciblé par le paiement
5. Dans l'admin Django, se rendre sur `3.3 Modèles d'impression`.
6. Dans les objets `Payment confirmation` et `Payment refund`: ajouter le type de document créé aux étapes 3 et 4.
7. Dans les objets `Payment confirmation` et `Payment refund`: modifier le format de papier `Payment layout` selon les besoins (par exemple, la **Background image** (filigrane))

### Création des paramètres de paiements
1. Dans l'admin Django, se rendre sur `Paramètres de paiement`
2. Créer un objet `Paramètres de paiement`
3. Renseigner les credentials PostFinance Checkout (voir menu **Utilisateur d'application** dans le portail PostFinance Checkout)
4. Renseigner les modèles d'impression créés au chapitre précédent

### Activation dans le formulaire
1. Dans l'admin, sur la page d'édition du formulaire ciblé par le paiement, se rendre à l'onglet **Tarifs**
2. Ajouter des options de tarifs qui apparaitront sur la demande
3. **Sauvegarder et continuer d'éditer** le formulaire
4. Dans l'onglet **Paiements**, décocher l'option "Soumise à des frais"
5. Sélection les paramètres de paiement créé à l'étape précédente
6. Cocher la case **Soumis au paiement en ligne**

