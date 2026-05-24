#!/usr/bin/env bash
# init-planning.sh — копирует enterprise-ai-kit templates в текущий проект.
#
# Использование:
#   cd <your-project>
#   bash ~/Documents/enterprise-ai-kit/scripts/init-planning.sh
#
# Что делает:
#   1. Создаёт ./CLAUDE.md (если ещё нет) из templates/CLAUDE.md
#   2. Создаёт ./.planning/ (если ещё нет) — STATE.md + archive/ + critiques/ + stages/_template/
#   3. Создаёт ./docs/lessons-{technical,process}.md (если ещё нет)
#   4. Копирует scripts/docs-parity-check.sh в ./scripts/ (если ещё нет)
#
# Безопасность:
#   - Существующие файлы НЕ перезаписывает (только пропускает с warning)
#   - Не пушит, не комитит — только локальные изменения

set -euo pipefail

# Корень kit-а — где лежит этот скрипт + ../
KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="$(pwd)"

echo "📦 enterprise-ai-kit init (v0.2.0)"
echo "   kit: $KIT_ROOT"
echo "   target: $TARGET"
echo ""

# Защита: не запускать в самом kit-е
if [[ "$TARGET" == "$KIT_ROOT" ]]; then
  echo "❌ Нельзя запускать init в самом kit-е. cd в свой проект сначала."
  exit 1
fi

# Защита: target должен быть git-репо (чтобы файлы оказались под версионированием)
if [[ ! -d "$TARGET/.git" ]]; then
  echo "⚠️  $TARGET не git-репо. Продолжить? [y/N]"
  read -r ans
  [[ "$ans" == "y" || "$ans" == "Y" ]] || { echo "abort"; exit 1; }
fi

PROJECT_NAME=$(basename "$TARGET")
DATE=$(date +%Y-%m-%d)

# Helper: copy file with placeholder replacement (BSD sed-safe)
copy_with_subst() {
  local src="$1"
  local dst="$2"
  cp "$src" "$dst"
  sed -i.bak \
    -e "s|{{PROJECT_NAME}}|$PROJECT_NAME|g" \
    -e "s|{{DATE}}|$DATE|g" \
    -e "s|{{ACTIVE_PHASE}}|TODO|g" \
    -e "s|{{ACTIVE_PHASE_DESCRIPTION}}|TODO — заполни при первом обновлении|g" \
    -e "s|{{LAST_CLOSED_PHASE}}|—|g" \
    -e "s|{{LAST_CLOSED_DATE}}|—|g" \
    -e "s|{{LAST_CLOSED_DESCRIPTION}}|первый запуск, нечего закрывать|g" \
    -e "s|{{LAST_ARCHIVED_PHASE}}|—|g" \
    -e "s|{{CONTEXT}}|init-planning.sh|g" \
    "$dst" && rm "$dst.bak"
}

# 1. CLAUDE.md
if [[ -f "$TARGET/CLAUDE.md" ]]; then
  echo "⚠️  CLAUDE.md уже существует — пропускаю (вручную merge секции из templates/CLAUDE.md если нужно)"
else
  copy_with_subst "$KIT_ROOT/templates/CLAUDE.md" "$TARGET/CLAUDE.md"
  echo "✅ CLAUDE.md создан (project: $PROJECT_NAME)"
fi

# 2. .planning/
if [[ -d "$TARGET/.planning" ]]; then
  echo "⚠️  .planning/ уже существует — пропускаю"
else
  cp -r "$KIT_ROOT/templates/.planning" "$TARGET/.planning"
  copy_with_subst "$KIT_ROOT/templates/.planning/STATE.md" "$TARGET/.planning/STATE.md"
  echo "✅ .planning/ создан (STATE.md + archive/ + critiques/ + stages/_template/)"
fi

# 3. docs/lessons-*.md
mkdir -p "$TARGET/docs"
for lesson in lessons-technical lessons-process; do
  if [[ -f "$TARGET/docs/$lesson.md" ]]; then
    echo "⚠️  docs/$lesson.md уже существует — пропускаю"
  else
    copy_with_subst "$KIT_ROOT/templates/docs/$lesson.md" "$TARGET/docs/$lesson.md"
    echo "✅ docs/$lesson.md создан (skeleton)"
  fi
done

# 4. scripts/docs-parity-check.sh
mkdir -p "$TARGET/scripts"
if [[ -f "$TARGET/scripts/docs-parity-check.sh" ]]; then
  echo "⚠️  scripts/docs-parity-check.sh уже существует — пропускаю"
else
  cp "$KIT_ROOT/templates/scripts/docs-parity-check.sh" "$TARGET/scripts/docs-parity-check.sh"
  chmod +x "$TARGET/scripts/docs-parity-check.sh"
  echo "✅ scripts/docs-parity-check.sh создан (executable)"
fi

echo ""
echo "📝 Следующие шаги:"
echo "   1. Открой ./CLAUDE.md — заполни project-specific секции (build/deploy, ориентиры)"
echo "   2. Открой ./.planning/STATE.md — заполни YAML frontmatter (active_phase) + prod-инфра + креды pointer"
echo "   3. При начале первого подэтапа — создай .planning/stages/<N>/SUBPLAN.md по образцу _template/SUBPLAN.md"
echo "   4. По ходу — append в DECISIONS.md и docs/lessons-*.md"
echo "   5. По закрытию — VERIFICATION.md + STATE.md update + долги"
echo "   6. git add CLAUDE.md .planning/ docs/ scripts/  &&  git commit -m 'chore: init enterprise-ai-kit v0.2.0'"
echo ""
echo "Philosophy: $KIT_ROOT/docs/PHILOSOPHY.md"
echo "Changelog: $KIT_ROOT/CHANGELOG.md"
