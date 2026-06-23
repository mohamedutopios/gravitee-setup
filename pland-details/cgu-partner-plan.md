# Conditions Générales d'Utilisation — JWT Partner Plan

**Médiathèque Centrale — Plan Partenaire JWT (B2B)**
**Version** : 1.0
**Date d'effet** : 21 juin 2026

## 1. Préambule

Le plan **JWT Partner Plan** est destiné aux établissements partenaires (bibliothèques, médiathèques, structures éducatives) souhaitant intégrer le catalogue de la Médiathèque Centrale dans leurs propres systèmes d'information.

L'authentification s'effectue par **JSON Web Token signé HS256** (puis migration vers RS256 dans la roadmap Q3). Le présent contrat est conclu entre l'établissement partenaire (« le Partenaire ») et la Médiathèque Centrale (« le Fournisseur »).

## 2. Conditions d'éligibilité

Pour souscrire au plan Partenaire, le souscripteur doit :

- Représenter une **personne morale** publique ou privée à but non lucratif
- Justifier d'une activité culturelle, éducative ou de recherche
- Désigner un **responsable technique** et un **responsable contractuel** distincts

L'approbation de la souscription est instantanée mais le Fournisseur se réserve un droit d'audit a posteriori sur l'usage effectif.

## 3. Modalités d'authentification

Le Partenaire reçoit un **secret HMAC** confidentiel après acceptation des présentes CGU. Ce secret sert à signer les tokens JWT présentés à la passerelle API.

Le Partenaire s'engage à :

- Stocker le secret dans un **gestionnaire de secrets** (Vault, AWS Secrets Manager, Azure Key Vault, ou équivalent)
- **Ne jamais le commiter** dans un dépôt de code, même privé
- Procéder à une **rotation annuelle** du secret (à l'initiative du Partenaire, via le portail)
- Notifier le Fournisseur dans les **24 heures** en cas de suspicion de fuite

Le claim `client_id` du JWT doit correspondre exactement à l'identifiant déclaré dans l'application abonnée. Le claim `iss` doit être une URL HTTPS appartenant au Partenaire. Le TTL maximum d'un token est de **1 heure** (`exp - iat ≤ 3600`).

## 4. Quotas et SLA

| Caractéristique | Valeur |
|---|---|
| Débit instantané | 200 requêtes / 10 secondes (par défaut, ajustable contractuellement) |
| Volume mensuel | Illimité (gouverné par contrat) |
| Latence cible | p95 ≤ 200 ms |
| Disponibilité cible | 99,9% mensuel |
| Notification d'incident | < 15 min via webhook + email |

Le Partenaire peut négocier une augmentation de la limite via avenant ; la nouvelle valeur sera portée dans la metadata `rate-limit` de sa souscription.

## 5. Engagements du Partenaire

Le Partenaire s'engage à :

- Mettre en cache les réponses lorsque la donnée le permet (TTL ≥ 1h sur les références bibliographiques stables)
- Implémenter une stratégie de retry avec back-off exponentiel
- Maintenir une journalisation côté Partenaire des appels effectués (au minimum : horodatage, endpoint, statut HTTP)
- Communiquer au Fournisseur tout incident de sécurité dans les 72h conformément au RGPD si des données à caractère personnel sont concernées

## 6. Données échangées

Les données du catalogue Library API peuvent contenir :

- Métadonnées bibliographiques (titre, auteur, ISBN, résumé) — données publiques
- Identifiants internes (`book.id`) — données techniques sans caractère personnel
- Disponibilité physique en rayon — données opérationnelles

**Aucune donnée à caractère personnel** des usagers de la Médiathèque Centrale n'est exposée par cette API. Si une telle exposition devenait nécessaire, un avenant DPA serait requis.

## 7. Marque et communication

Le Partenaire est autorisé à mentionner « Données fournies par la Médiathèque Centrale » dans son interface, avec lien retour vers `https://library.demo`. L'usage du logo nécessite une autorisation écrite préalable.

## 8. Audit et reporting

Le Fournisseur fournit au Partenaire un **rapport mensuel d'usage** accessible depuis le portail (volumes, latence p50/p95/p99, taux d'erreur, top endpoints).

Le Partenaire peut être audité (logs, configuration) sur préavis de 30 jours en cas de doute sur la conformité aux présentes CGU.

## 9. Résiliation

Chaque partie peut résilier le contrat avec un préavis de **3 mois**. Le Fournisseur peut résilier sans préavis en cas de :

- Violation manifeste des présentes CGU
- Fuite du secret HMAC sans action corrective du Partenaire
- Usage de l'API à des fins de redistribution commerciale non autorisée

À la résiliation, le Partenaire dispose de 30 jours pour purger les données mises en cache.

## 10. Contact

| Sujet | Contact |
|---|---|
| Support technique | `support-partners@library.demo` |
| Sécurité (fuite, incident) | `security@library.demo` |
| Contrat / juridique | `legal@library.demo` |

---

*En souscrivant au présent plan, le Partenaire reconnaît avoir pris connaissance et accepté l'intégralité des présentes Conditions Générales d'Utilisation.*
