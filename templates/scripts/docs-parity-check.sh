#!/usr/bin/env bash
# docs-parity-check.sh — minimal drift control для docs vs реальный код.
#
# Использование:
#   bash scripts/docs-parity-check.sh
#   bash scripts/docs-parity-check.sh --ci  (exit 1 если drift найден)
#
# Что делает:
#   1. Парсит docs/architecture/*.md (или указанный каталог) для упомянутых файлов / endpoints / ADR ссылок
#   2. Проверяет их существование в filesystem
#   3. Выводит расхождения
#
# Extract из enterprise-ai-kit Iteration 2 (минимальная версия — расширяй под свой проект).
# См. PHILOSOPHY.md §«Sync stage».

set -euo pipefail

CI_MODE=false
[[ "${1:-}" == "--ci" ]] && CI_MODE=true

DOCS_DIR="${DOCS_DIR:-docs/architecture}"
ADR_DIR="${ADR_DIR:-docs/adr}"

echo "🔍 docs-parity-check"
echo "   scanning: $DOCS_DIR"
echo "   adr ref: $ADR_DIR"
echo ""

DRIFT_COUNT=0

# 1. Проверить что все упомянутые в docs/ файлы пути существуют
if [[ -d "$DOCS_DIR" ]]; then
  echo "── §1. File path references in $DOCS_DIR/*.md ──"
  # Ищем backticks с похожими на пути строками (содержат / + расширение)
  grep -rhoE '`[a-zA-Z0-9_./@-]+/[a-zA-Z0-9_.-]+\.(ts|js|md|yaml|yml|sh|sql|json)`' "$DOCS_DIR" \
    | sort -u | tr -d '`' | while read -r path; do
    [[ -z "$path" ]] && continue
    # Пропускаем абсолютные пути и URL'ы
    [[ "$path" =~ ^/ ]] && continue
    [[ "$path" =~ ^http ]] && continue
    if [[ ! -e "$path" ]]; then
      echo "  ⚠️  documented but missing: $path"
      DRIFT_COUNT=$((DRIFT_COUNT + 1))
    fi
  done
  echo ""
fi

# 2. Проверить что все ADR ссылки (ADR-XXXX) имеют соответствующий файл
if [[ -d "$ADR_DIR" ]]; then
  echo "── §2. ADR references ──"
  grep -rhoE 'ADR-[0-9]{4}' "$DOCS_DIR" "$ADR_DIR" 2>/dev/null \
    | sort -u | while read -r adr_ref; do
    # Конвертируем ADR-0001 → adr-0001
    adr_num="${adr_ref#ADR-}"
    if ! ls "$ADR_DIR"/adr-${adr_num}-*.md >/dev/null 2>&1; then
      echo "  ⚠️  referenced but not found: $adr_ref"
      DRIFT_COUNT=$((DRIFT_COUNT + 1))
    fi
  done
  echo ""
fi

# 3. Sanity check: STATE.md упоминает текущую фазу — есть ли SUBPLAN под неё?
if [[ -f ".planning/STATE.md" ]]; then
  echo "── §3. STATE.md → SUBPLAN sanity ──"
  ACTIVE_PHASE=$(grep -oE 'active_phase:\s*["]?[A-Z0-9.-]+' .planning/STATE.md 2>/dev/null | head -1 | sed 's/.*:\s*"*//')
  if [[ -n "${ACTIVE_PHASE:-}" && "$ACTIVE_PHASE" != "null" ]]; then
    SUBPLAN_PATTERN=".planning/stages/${ACTIVE_PHASE%%.*}/SUBPLAN*${ACTIVE_PHASE}*.md"
    if ! ls $SUBPLAN_PATTERN >/dev/null 2>&1; then
      echo "  ⚠️  STATE.md active_phase=$ACTIVE_PHASE — но SUBPLAN не найден ($SUBPLAN_PATTERN)"
      DRIFT_COUNT=$((DRIFT_COUNT + 1))
    fi
  fi
  echo ""
fi

# Итог
echo "────────"
if [[ $DRIFT_COUNT -eq 0 ]]; then
  echo "✅ no drift detected"
  exit 0
else
  echo "❌ $DRIFT_COUNT drift item(s) found"
  $CI_MODE && exit 1
  exit 0
fi
