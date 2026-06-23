# Conditions Générales d'Utilisation — OAuth2 Mobile Plan

**Médiathèque Centrale — Application mobile officielle**
**Version** : 1.0
**Date d'effet** : 21 juin 2026

## 1. Champ d'application

Les présentes CGU s'appliquent à l'usage de l'API Library via l'**application mobile officielle de la Médiathèque Centrale** ou toute application tierce autorisée par contrat. L'authentification s'effectue par **OAuth 2.0 / OpenID Connect** auprès de l'IdP Keycloak de la Médiathèque.

En vous connectant via l'application, vous (« l'Utilisateur ») acceptez les présentes conditions.

## 2. Création de compte et authentification

L'accès à l'API mobile nécessite un **compte utilisateur** créé sur le portail de la Médiathèque Centrale. L'authentification utilise le flow OAuth 2.0 **Authorization Code + PKCE**, conforme aux recommandations de la RFC 8252.

Les credentials de l'Utilisateur (identifiant, mot de passe) sont gérés exclusivement par Keycloak. La Médiathèque ne stocke pas le mot de passe en clair.

## 3. Données personnelles traitées — RGPD

### 3.1 Données collectées

| Catégorie | Données | Finalité | Base légale |
|---|---|---|---|
| Identification | Nom, prénom, email | Création de compte | Exécution du contrat |
| Authentification | Hash mot de passe | Connexion | Exécution du contrat |
| Usage | Logs d'accès API (horodatage, endpoint, statut, IP) | Sécurité et débogage | Intérêt légitime |
| Préférences | Livres consultés, favoris | Recommandations | Consentement (révocable) |

### 3.2 Durée de conservation

- Données de compte : durée de la relation contractuelle + 1 an
- Logs d'accès : 12 mois
- Données de préférence : jusqu'à révocation du consentement

### 3.3 Droits de l'Utilisateur

Conformément aux articles 15 à 22 du RGPD, l'Utilisateur dispose à tout moment :

- D'un **droit d'accès** à ses données
- D'un **droit de rectification** et d'effacement
- D'un **droit à la portabilité** (export JSON)
- D'un **droit d'opposition** au traitement
- D'un **droit à la limitation** du traitement

Pour exercer ces droits : `dpo@library.demo`. Délai de réponse maximal : 30 jours.

### 3.4 Cookies et traceurs

L'application utilise uniquement des cookies techniques nécessaires au fonctionnement (session, CSRF token). Aucun cookie analytique ou publicitaire n'est déposé sans consentement explicite.

## 4. Limites d'usage

| Limite | Valeur |
|---|---|
| Débit instantané | 500 requêtes / 10 secondes **par utilisateur** |
| Volume journalier | 50 000 requêtes par utilisateur |
| Durée de validité du token | 5 minutes (renouvelable via refresh token, valide 30 jours) |
| Scope requis | `library:read` |

Les compteurs sont **par utilisateur authentifié**, indépendamment de l'application utilisée.

## 5. Sécurité

- Communications chiffrées en **TLS 1.3** uniquement
- Tokens signés en **RS256** avec rotation hebdomadaire des clés (JWKS_URL)
- Possibilité de **révoquer toutes les sessions actives** depuis le portail (utile en cas de perte d'appareil)

En cas de perte ou vol de votre appareil : connectez-vous au portail depuis un autre appareil et utilisez « Déconnecter toutes les sessions ».

## 6. Comportement attendu

L'Utilisateur s'engage à :

- Ne pas tenter de contourner les limites de débit (pooling de comptes, rotation automatique)
- Ne pas utiliser l'API pour extraire massivement le catalogue à des fins commerciales
- Signaler tout comportement anormal observé (réponses erronées, fuites apparentes)

## 7. Disponibilité

L'API mobile est fournie avec un objectif de disponibilité de **99,5% mensuel** hors maintenance planifiée. Les maintenances sont annoncées dans l'application avec un préavis minimum de 48 heures.

## 8. Limitation de responsabilité

La Médiathèque ne saurait être tenue responsable :

- Des dommages indirects (perte de chance, perte de données côté Utilisateur)
- D'une indisponibilité due à un cas de force majeure
- D'un usage non conforme aux présentes CGU

## 9. Modification des CGU

Toute modification substantielle des présentes CGU sera notifiée à l'Utilisateur par email avec un préavis de **30 jours**. La poursuite de l'usage après ce délai vaut acceptation.

## 10. Contact et réclamations

| Sujet | Contact |
|---|---|
| Support utilisateur | `${api.metadata['Support']}` |
| DPO (RGPD) | `dpo@library.demo` |
| Réclamation CNIL | <https://www.cnil.fr> |

---

*Le présent document a valeur contractuelle. Une copie peut être téléchargée à tout moment depuis votre compte utilisateur.*
