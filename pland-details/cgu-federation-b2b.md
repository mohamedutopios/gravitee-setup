# Conditions Générales d'Utilisation — mTLS Partner Plan

**Médiathèque Centrale — Fédération B2B sécurisée par certificat**
**Version** : 1.0
**Date d'effet** : 21 juin 2026

## 1. Préambule

Le plan **mTLS Partner Plan** est destiné à un cercle restreint de **partenaires institutionnels de confiance** (réseaux fédérés de bibliothèques, organismes publics, archives nationales). L'authentification s'effectue par **certificat client X.509** (mTLS) émis par une autorité de certification (CA) approuvée par la Médiathèque Centrale.

Ce plan offre le **plus haut niveau de sécurité** disponible et bénéficie en contrepartie de **quotas SLA renforcés**.

## 2. Conditions d'éligibilité

L'éligibilité au plan mTLS est soumise à validation manuelle et au respect des critères suivants :

- Personne morale ayant signé la **convention-cadre fédération** avec la Médiathèque Centrale
- Capacité technique à gérer une PKI (génération CSR, déploiement de certificats côté client, rotation)
- Désignation d'un **point de contact sécurité** (PSO ou équivalent)
- Engagement à se conformer aux standards de sécurité ISO 27001 ou équivalent

## 3. Émission et cycle de vie du certificat

### 3.1 Émission

1. Le Partenaire génère une **CSR** (Certificate Signing Request) avec une clé privée RSA 4096 bits ou EC P-384
2. La CSR est transmise par canal sécurisé (PGP ou portail TLS dédié) au Fournisseur
3. Le Fournisseur signe et retourne le certificat client (CN = identifiant Partenaire, validité 12 mois)
4. Le Partenaire enregistre l'empreinte du certificat dans sa souscription via le portail

### 3.2 Rotation

Les certificats ont une **durée de validité de 12 mois**. Le Partenaire doit initier le renouvellement au moins **30 jours avant expiration** pour assurer la continuité de service.

### 3.3 Révocation

Le Partenaire doit notifier le Fournisseur dans les **2 heures** en cas de :

- Compromission suspectée de la clé privée
- Départ d'un personnel ayant accès aux clés sans rotation préalable
- Changement de prestataire d'infrastructure

Le Fournisseur procède alors à une révocation immédiate (CRL + retrait de la souscription).

## 4. Architecture technique

Le mTLS est terminé au niveau de la passerelle ou d'un reverse proxy en amont. Le Partenaire doit :

- Présenter le certificat client à chaque connexion TLS
- Supporter TLS 1.2 minimum (TLS 1.3 recommandé)
- Configurer ses clients HTTP pour réutiliser les connexions (keep-alive) — le handshake mTLS étant coûteux

L'endpoint de production est : `https://api.library.demo/library/*`

## 5. Quotas et SLA Premium

| Caractéristique | Valeur |
|---|---|
| Débit instantané | 1 000 requêtes / 10 secondes |
| Volume mensuel | Illimité contractuellement |
| Disponibilité | 99,95% mensuel (engagement contractuel avec pénalités) |
| Latence p99 | ≤ 300 ms |
| Support | 24/7 — escalade < 30 min |
| Notification d'incident | Webhook + email + appel pour incident majeur |

Les pénalités pour non-respect du SLA sont définies dans la convention-cadre.

## 6. Périmètre fonctionnel

Le plan mTLS donne accès à :

- ✅ Lecture complète du catalogue (`/books/**`)
- ✅ Métadonnées étendues (incluant champs internes)
- ✅ Endpoints de synchronisation différentielle (`/sync/**`)
- ❌ Endpoints administratifs (`/admin/**`) — restriction par Resource Filtering
- ❌ Données à caractère personnel des usagers

## 7. Engagements croisés

### Engagements du Partenaire

- Maintenir un inventaire à jour des systèmes consommant l'API
- Pratiquer des audits de sécurité annuels avec partage du rapport au Fournisseur
- Notifier tout changement substantiel d'architecture
- Participer aux exercices de continuité d'activité organisés annuellement

### Engagements du Fournisseur

- Maintenir l'infrastructure conforme aux exigences du Partenaire le plus exigeant de la fédération
- Fournir un **point de contact dédié** (CSM) joignable en heures ouvrées
- Communiquer la roadmap d'évolution de l'API avec au moins 6 mois d'avance pour les changements majeurs

## 8. Données et propriété intellectuelle

Les données restent la propriété de la Médiathèque Centrale. Le Partenaire dispose d'un **droit d'usage** non exclusif, non transférable, sur la durée du contrat.

Les données peuvent être stockées et indexées dans les systèmes du Partenaire pour fournir un service aux usagers finaux de l'établissement. Toute utilisation hors de ce cadre nécessite un avenant.

## 9. Résiliation

La résiliation s'inscrit dans le cadre de la convention-cadre fédération. Préavis minimum : **6 mois**. À la résiliation :

- Le certificat est révoqué dans les 24h suivant la date d'effet
- Le Partenaire dispose de 90 jours pour purger les données dérivées
- Un audit de purge peut être demandé par le Fournisseur

## 10. Force majeure et confidentialité

Les présentes CGU sont placées sous le sceau de la confidentialité. Aucune partie ne communique publiquement sur les termes du contrat sans accord écrit de l'autre.

---

| Contact | Adresse |
|---|---|
| Customer Success Manager | `csm-federation@library.demo` |
| Sécurité (révocation, incident) | `security@library.demo` |
| Astreinte 24/7 | Numéro fourni au contrat |

*Toute correspondance contractuelle doit être signée numériquement par une autorité reconnue.*
