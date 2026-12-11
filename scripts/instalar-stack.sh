#!/usr/bin/env bash
set -euo pipefail

STACK="${1:-}"
if [ -z "$STACK" ]; then
  echo "Uso: $0 <nome-da-stack> [--global] [--atualizar]"
  exit 1
fi
shift

GLOBAL_FLAG=""
ATUALIZAR=0
REPO="WillianQuintino/skills-stacks"
BRANCH="main"

for arg in "$@"; do
  case "$arg" in
    --global|-g) GLOBAL_FLAG="-g" ;;
    --atualizar|-u) ATUALIZAR=1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCAL_FILE="$SCRIPT_DIR/../stacks/$STACK.md"

if [ -f "$LOCAL_FILE" ]; then
  echo "Lendo stack local: $LOCAL_FILE"
  CONTENT="$(cat "$LOCAL_FILE")"
else
  URL="https://raw.githubusercontent.com/$REPO/$BRANCH/stacks/$STACK.md"
  echo "Baixando stack de: $URL"
  CONTENT="$(curl -fsSL "$URL")"
fi

SECTION=""
while IFS= read -r line; do
  if [[ "$line" =~ ^##[[:space:]]+Skills ]]; then SECTION="skills"; continue; fi
  if [[ "$line" =~ ^##[[:space:]]+Comandos[[:space:]]+extras ]]; then SECTION="extras"; continue; fi
  if [[ "$line" =~ ^##[[:space:]]+ ]]; then SECTION=""; continue; fi

  if [[ "$line" =~ ^[[:space:]]*-[[:space:]]*\`([^\`]+)\` ]]; then
    ITEM="${BASH_REMATCH[1]}"
    if [ "$SECTION" = "skills" ]; then
      echo ""
      echo ">> npx skills add $ITEM $GLOBAL_FLAG -y"
      # shellcheck disable=SC2086
      npx skills add $ITEM $GLOBAL_FLAG -y
    elif [ "$SECTION" = "extras" ]; then
      echo ""
      echo ">> $ITEM"
      eval "$ITEM"
    fi
  fi
done <<< "$CONTENT"

if [ "$ATUALIZAR" -eq 1 ]; then
  echo ""
  echo ">> npx skills update"
  npx skills update
fi

echo ""
echo "Stack '$STACK' aplicada com sucesso!"
