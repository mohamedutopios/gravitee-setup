#!/usr/bin/env bash
#
# scripts/seed-groups.sh
#
# Crée les groupes de démo dans Gravitee APIM via la Management API.
#
# Idempotent : si un groupe existe déjà, il est ignoré (pas d'erreur).
#
# Usage :
#   ./scripts/seed-groups.sh
#   ./scripts/seed-groups.sh --base-url http://localhost:8083 --user admin --password admin
#   ./scripts/seed-groups.sh --dry-run
#
# Pré-requis : curl, jq

set -euo pipefail

# ─── Configuration par défaut ───────────────────────────────
BASE_URL="${BASE_URL:-http://localhost:8083}"
ADMIN_USER="${ADMIN_USER:-admin}"
ADMIN_PASS="${ADMIN_PASS:-admin}"
ORG_ID="${ORG_ID:-DEFAULT}"
ENV_ID="${ENV_ID:-DEFAULT}"
DRY_RUN=false

# ─── Parse CLI ──────────────────────────────────────────────
while [[ $# -gt 0 ]]; do
  case "$1" in
    --base-url)   BASE_URL="$2"; shift 2 ;;
    --user)       ADMIN_USER="$2"; shift 2 ;;
    --password)   ADMIN_PASS="$2"; shift 2 ;;
    --org)        ORG_ID="$2"; shift 2 ;;
    --env)        ENV_ID="$2"; shift 2 ;;
    --dry-run)    DRY_RUN=true; shift ;;
    -h|--help)
      grep '^#' "$0" | sed 's/^# \?//' | head -20
      exit 0
      ;;
    *)            echo "Option inconnue : $1" >&2; exit 2 ;;
  esac
done

# ─── Vérifs préalables ──────────────────────────────────────
for bin in curl jq; do
  if ! command -v "$bin" >/dev/null 2>&1; then
    echo "❌ Outil requis manquant : $bin"
    exit 3
  fi
done

API="${BASE_URL}/management/v2/organizations/${ORG_ID}/environments/${ENV_ID}"
AUTH=( -u "${ADMIN_USER}:${ADMIN_PASS}" )

# Test connectivité + auth
echo "→ Test connexion à ${BASE_URL} avec utilisateur ${ADMIN_USER}…"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "${AUTH[@]}" "${API}/groups" || true)
case "${HTTP_CODE}" in
  200) echo "  ✅ Authentification OK" ;;
  401|403)
    echo "  ❌ Authentification refusée (${HTTP_CODE}). Vérifier --user / --password."
    exit 4
    ;;
  000)
    echo "  ❌ Impossible de joindre ${BASE_URL}. La Management API est-elle démarrée ?"
    exit 5
    ;;
  *)
    echo "  ⚠️  Réponse inattendue (${HTTP_CODE}). On continue à tes risques."
    ;;
esac

# ─── Définition des groupes à créer ─────────────────────────
# Format : "ID|Name|Description"
GROUPS=(
  "free-tier|Free Tier|Utilisateurs du tier gratuit — exclus du plan Premium"
  "eu-partners|EU Partners|Partenaires de l'espace économique européen — RGPD strict"
  "internal|Internal Staff|Personnel interne de la Médiathèque — accès complet"
  "federation-b2b|Federation B2B|Partenaires institutionnels en convention fédération"
)

# ─── Création ───────────────────────────────────────────────
echo ""
echo "→ Vérification / création de ${#GROUPS[@]} groupes…"

existing_groups=$(
  curl -sS "${AUTH[@]}" "${API}/groups?perPage=200" |
    jq -r '.data[]?.name // empty'
)

created=0
skipped=0

for entry in "${GROUPS[@]}"; do
  IFS='|' read -r id name description <<< "$entry"

  if echo "${existing_groups}" | grep -Fxq "${name}"; then
    echo "  ⏭  '${name}' existe déjà — ignoré"
    skipped=$((skipped + 1))
    continue
  fi

  payload=$(jq -nc \
    --arg name "${name}" \
    --arg description "${description}" \
    '{
       name: $name,
       description: $description,
       max_invitation: 100,
       lock_api_role: false,
       lock_application_role: false,
       system_invitation: false,
       email_invitation: false,
       disable_membership_notifications: false
     }')

  if "${DRY_RUN}"; then
    echo "  🔍 [dry-run] créerait '${name}' : ${payload}"
    continue
  fi

  resp_code=$(
    curl -sS -o /tmp/seed-groups-resp.json -w "%{http_code}" \
      -X POST "${API}/groups" \
      "${AUTH[@]}" \
      -H "Content-Type: application/json" \
      -d "${payload}"
  )

  if [[ "${resp_code}" =~ ^2 ]]; then
    echo "  ✅ '${name}' créé"
    created=$((created + 1))
  else
    echo "  ❌ Erreur création '${name}' (HTTP ${resp_code}) :"
    cat /tmp/seed-groups-resp.json
    echo ""
  fi
done

# ─── Récap ──────────────────────────────────────────────────
echo ""
echo "──────────────────────────────────────"
echo "Bilan : ${created} créé(s), ${skipped} déjà existant(s)"
echo "──────────────────────────────────────"

if "${DRY_RUN}"; then
  echo "Mode dry-run : aucune modification réelle effectuée."
  exit 0
fi

# Affichage des groupes existants (vérification)
echo ""
echo "→ Liste actuelle des groupes :"
curl -sS "${AUTH[@]}" "${API}/groups?perPage=200" |
  jq -r '.data[]? | "  • \(.name) (id=\(.id))"'

echo ""
echo "✅ Terminé. Ces groupes sont maintenant utilisables :"
echo "   - dans Organization → Settings → Groups (pour assigner des users)"
echo "   - dans un plan → étape General → Access-Control → Groups excluded"
