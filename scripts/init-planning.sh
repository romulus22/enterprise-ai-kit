#!/usr/bin/env bash
# init-planning.sh — копирует enterprise-ai-kit templates в текущий проект.
#
# Использование:
#   cd <your-project>
#   bash ~/Documents/enterprise-ai-kit/scripts/init-planning.sh
#
# Что делает:
#   1. Создаёт ./CLAUDE.md (если ещё нет) из templates/CLAUDE.md
#   2. Создаёт ./.planning/ (если ещё нет) из templates/.planning/
#   3. Опционально добавляет docs/get-shit-done/ в .gitignore (если ты тоже клонишь GSD для reference)
#
# Безопасность:
#   - Существующие файлы НЕ перезаписывает (только пропускает с warning)
#   - Не пушит, не комитит — только локальные изменения

set -euo pipefail

# Корень kit-а — где лежит этот скрипт + ../
KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="$(pwd)"

echo "📦 enterprise-ai-kit init"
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

# 1. CLAUDE.md
if [[ -f "$TARGET/CLAUDE.md" ]]; then
  echo "⚠️  CLAUDE.md уже существует — пропускаю (вручную merge секции из templates/CLAUDE.md если нужно)"
else
  cp "$KIT_ROOT/templates/CLAUDE.md" "$TARGET/CLAUDE.md"
  PROJECT_NAME=$(basename "$TARGET")
  # Замена placeholder (BSD sed на macOS требует пустого '' после -i)
  sed -i.bak "s|{{PROJECT_NAME}}|$PROJECT_NAME|g" "$TARGET/CLAUDE.md" && rm "$TARGET/CLAUDE.md.bak"
  echo "✅ CLAUDE.md создан (project: $PROJECT_NAME)"
fi

# 2. .planning/
if [[ -d "$TARGET/.planning" ]]; then
  echo "⚠️  .planning/ уже существует — пропускаю"
else
  cp -r "$KIT_ROOT/templates/.planning" "$TARGET/.planning"
  # Заполнить STATE.md плейсхолдеры базово
  DATE=$(date +%Y-%m-%d)
  sed -i.bak \
    -e "s|{{PROJECT_NAME}}|$(basename "$TARGET")|g" \
    -e "s|{{DATE}}|$DATE|g" \
    -e "s|{{ACTIVE_PHASE}}|TODO|g" \
    -e "s|{{ACTIVE_PHASE_DESCRIPTION}}|TODO — заполни при первом обновлении|g" \
    -e "s|{{LAST_CLOSED_PHASE}}|—|g" \
    -e "s|{{LAST_CLOSED_DATE}}|—|g" \
    -e "s|{{LAST_CLOSED_DESCRIPTION}}|первый запуск, нечего закрывать|g" \
    -e "s|{{CONTEXT}}|init-planning.sh|g" \
    "$TARGET/.planning/STATE.md" && rm "$TARGET/.planning/STATE.md.bak"
  echo "✅ .planning/ создан с шаблоном STATE.md"
fi

echo ""
echo "📝 Следующие шаги:"
echo "   1. Открой ./CLAUDE.md — заполни project-specific секции"
echo "   2. Открой ./.planning/STATE.md — заполни Active phase, prod-инфру, креды"
echo "   3. git add CLAUDE.md .planning/  &&  git commit -m 'chore: init enterprise-ai-kit'"
echo "   4. При закрытии первого подэтапа — создай .planning/stages/<N>/{VERIFICATION,DECISIONS}.md"
echo ""
echo "Philosophy: $KIT_ROOT/docs/PHILOSOPHY.md"
