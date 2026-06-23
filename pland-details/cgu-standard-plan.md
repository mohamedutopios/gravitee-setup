# Conditions Générales d'Utilisation — Standard API Key Plan

**Médiathèque Centrale — Plan Standard**
**Version** : 1.0
**Date d'effet** : 21 juin 2026

## 1. Objet

Les présentes Conditions Générales d'Utilisation (« CGU ») régissent l'accès et l'usage de l'API Library mise à disposition par la Médiathèque Centrale (« le Fournisseur ») via son portail développeur, dans le cadre du plan d'abonnement **Standard API Key Plan** (« le Plan »).

L'acceptation des présentes CGU est un prérequis à la souscription au Plan. En cochant la case d'acceptation, le souscripteur (« le Consommateur ») reconnaît avoir lu, compris et accepté l'intégralité de ces conditions.

## 2. Description du service

Le Plan Standard donne accès en lecture aux ressources suivantes de l'API Library :

- `GET /books` — liste des ouvrages
- `GET /books/{id}` — détail d'un ouvrage
- `GET /authors` — liste des auteurs
- `GET /authors/{id}` — détail d'un auteur

L'usage est limité à des fins **non commerciales** : projets personnels, consultation, recherche académique, prototypes.

## 3. Limitations d'usage

| Limite | Valeur |
|---|---|
| Débit instantané | 10 requêtes par tranche de 10 secondes |
| Volume horaire | 1 000 requêtes par heure |
| Durée de validité de la clé | 90 jours (renouvelable depuis le portail) |

Tout dépassement déclenche une réponse HTTP `429 Too Many Requests`. Le Consommateur s'engage à respecter ces limites et à mettre en œuvre une gestion d'erreur appropriée (retry avec back-off exponentiel, file d'attente côté client).

## 4. Validation manuelle de la souscription

La souscription au Plan Standard est soumise à validation manuelle par le Fournisseur dans un délai indicatif de **48 heures ouvrées**. Le Consommateur doit motiver sa demande au moment de la souscription (champ commentaire obligatoire).

Le Fournisseur se réserve le droit de refuser ou de révoquer toute souscription sans avoir à motiver sa décision.

## 5. Confidentialité de la clé d'API

La clé d'API délivrée est **strictement personnelle**. Le Consommateur s'engage à :

- Ne pas la partager avec un tiers
- Ne pas l'embarquer dans du code client public (mobile, frontend web, dépôt Git)
- La stocker de manière sécurisée (gestionnaire de secrets, variables d'environnement)
- Notifier immédiatement le Fournisseur en cas de compromission suspectée

En cas de fuite avérée, le Fournisseur révoquera la clé sans préavis.

## 6. Données et propriété intellectuelle

Les données retournées par l'API restent la propriété de la Médiathèque Centrale et/ou de ses partenaires éditeurs. Le Consommateur est autorisé à :

- Afficher les données dans son application personnelle
- Les stocker en cache local pour des durées raisonnables (≤ 24h)
- Les citer en référençant la source

Toute redistribution massive ou revente est **strictement interdite**.

## 7. Disponibilité et SLA

Le Plan Standard est fourni **« en l'état »**, sans garantie de disponibilité. Niveau de service annoncé : **${api.metadata['SLA']}**. Le Fournisseur fait raisonnablement ses efforts pour assurer un taux de disponibilité supérieur à 99% sur une base mensuelle, sans engagement contractuel.

Les opérations de maintenance planifiées sont annoncées sur le portail développeur avec un préavis minimum de 7 jours.

## 8. Modification et résiliation

Le Fournisseur se réserve le droit de modifier les présentes CGU à tout moment. Toute modification fera l'objet d'une notification par le portail et nécessitera une nouvelle acceptation.

Le Consommateur peut résilier sa souscription à tout moment depuis le portail. Le Fournisseur peut suspendre ou résilier l'accès en cas de :

- Non-respect des présentes CGU
- Usage manifestement abusif (scraping massif, contournement des limites)
- Période d'inactivité supérieure à 6 mois

## 9. Responsabilité

L'usage de l'API est sous la responsabilité exclusive du Consommateur. Le Fournisseur ne saurait être tenu responsable des conséquences directes ou indirectes d'un usage de l'API dans une application tierce.

## 10. Droit applicable

Les présentes CGU sont régies par le droit français. Tout litige sera soumis aux tribunaux compétents de Paris.

---

**Contact** : `${api.metadata['Support']}`
**Documentation** : <https://library.demo/docs>
**Environnement** : `${api.metadata['Environment']}` · **Backend** : `${api.metadata['Backend']}`
