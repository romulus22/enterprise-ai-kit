# Changelog

Все значимые изменения в kit-е документируются здесь. Формат основан на [Keep a Changelog](https://keepachangelog.com/), версионирование — semver (но в Phase A не выпускаем релизы — это git-tracked changelog).

---

## [v0.2.0] — 2026-05-24 — Iteration 2 (comparative analysis vs GSD-redux)

**Метод:** structured comparison of a real-world enterprise project vs GSD-redux (полноценный framework). Из comparison извлечены universal patterns которых не было в v0.1.0.

### Added

#### Templates / артефакты

- **`templates/.planning/stages/_template/SUBPLAN.md`** — план под-этапа **до** реализации. Закрывает gap «чат-список scope не оставляет paper trail» (Philosophy §7 Plan before code).
- **`templates/.planning/archive/`** + README.md + .gitkeep — snapshot'ы STATE.md после rotation. Закрывает paradox «сам STATE.md становится источником context rot когда раздуется» (Philosophy §8 Lifecycle artifacts).
- **`templates/.planning/critiques/`** + README.md + .gitkeep — paper trail архитектурных критик + close-out trackers. Закрывает «следующая критика = full re-scan» (Philosophy §10 Audit close-out).
- **`templates/docs/lessons-technical.md`** — skeleton для language/framework/db/infra/CI quirks (Philosophy §9 Lessons by abstraction level).
- **`templates/docs/lessons-process.md`** — skeleton для workflow/planning/discipline rules (Philosophy §9).
- **`templates/scripts/docs-parity-check.sh`** — minimal drift control скрипт (grep-based, без external deps). Запускается локально или в CI.
- **`CHANGELOG.md`** — этот файл.

#### Philosophy principles

Расширено с 6 до 12 принципов:

- §7 Plan before code — всегда SUBPLAN
- §8 Lifecycle artifacts (rotate when big)
- §9 Lessons by abstraction level
- §10 Audit close-out tracking
- §11 Comparative extraction log (механизм расширения kit-а — Rule of Three + сравнения с eat-your-own-dogfood test)
- §12 явно перечисляет что НЕ решает (ранее было §«Что НЕ решает», теперь явно номерованный)

### Changed

- **`templates/CLAUDE.md`** — workflow расширен 3 секциями (перед / по ходу / при закрытии); добавлена секция ENTERPRISE-FIRST с явным запретом MVP-shortcuts; «Не делать» расширен (опросники, очерёдность после утверждения, push/commit без команды, CI-check после push).
- **`templates/.planning/STATE.md`** — добавлен YAML frontmatter (`active_phase`, `next_action`, `progress.percent`, `last_updated`) для machine-readable summary. Тело упрощено: убраны commit tables, добавлены pointers на archive/ и lessons-*.
- **`templates/.planning/README.md`** — обновлена структура (archive/, critiques/, agents/, _template/), таблица lifecycle расширена новыми событиями.
- **`scripts/init-planning.sh`** — создаёт новые dirs/files (lessons-*, scripts/), placeholder replacement расширен.
- **`README.md`** — обновлена структура, добавлен origin chapter с Iteration log, ссылка на CHANGELOG.

### Extracted from (full attribution)

Concrete patterns + source of extraction:

| Pattern | Source | Where in v0.2.0 |
|---|---|---|
| Slim STATE.md + archive lifecycle | originating project (rotation from ~50KB monolithic STATE.md) | `templates/.planning/STATE.md` + `archive/` + Philosophy §8 |
| Lessons split (technical / process) | originating project (split накопленных lessons по уровню абстракции) | `templates/docs/lessons-*.md` + Philosophy §9 |
| Critique close-out tracker | originating project (post-audit дифференциальный tracker для следующей iteration) | `templates/.planning/critiques/` + Philosophy §10 |
| SUBPLAN.md per sub-stage | originating project (десятки SUBPLAN.md за major stage, доказанная дисциплина) | `templates/.planning/stages/_template/SUBPLAN.md` + Philosophy §7 + CLAUDE.md workflow |
| STATE.md YAML frontmatter | GSD-redux STATE-MD-LIFECYCLE.md pattern | `templates/.planning/STATE.md` header |
| Drift-control test (docs vs code) | GSD-redux drift-control test pattern (адаптировано как minimal bash script) | `templates/scripts/docs-parity-check.sh` |
| ENTERPRISE-FIRST в CLAUDE.md | originating project's global CLAUDE.md (применено к десяткам commits / decisions) | `templates/CLAUDE.md` ENTERPRISE-FIRST section |
| «Не предлагать опросники когда правильный путь один» | originating project's accumulated feedback (anti-pattern для AI agent) | `templates/CLAUDE.md` «Не делать» |

### Removed

— (ничего не удалено, v0.2.0 backward-compatible с v0.1.0; проекты на v0.1.0 могут вручную merge новые templates по желанию)

### Migration v0.1.0 → v0.2.0 для existing проектов

```bash
# 1. Pull latest kit
cd ~/Documents/enterprise-ai-kit
git pull

# 2. Manual merge (init-planning.sh не перезаписывает existing files)
cd <your-project>

# 3. Создать новые dirs / files
mkdir -p .planning/archive .planning/critiques docs scripts
cp ~/Documents/enterprise-ai-kit/templates/.planning/archive/README.md .planning/archive/
cp ~/Documents/enterprise-ai-kit/templates/.planning/critiques/README.md .planning/critiques/
cp ~/Documents/enterprise-ai-kit/templates/.planning/stages/_template/SUBPLAN.md .planning/stages/_template/
cp ~/Documents/enterprise-ai-kit/templates/docs/lessons-{technical,process}.md docs/
cp ~/Documents/enterprise-ai-kit/templates/scripts/docs-parity-check.sh scripts/ && chmod +x scripts/docs-parity-check.sh

# 4. Обновить existing CLAUDE.md / STATE.md / .planning/README.md — manual merge (diff with templates/)

# 5. Если STATE.md > 200 строк → rotate в archive/
```

---

## [v0.1.0] — 2026-05-16 — Iteration 1 (initial extract)

### Added

Minimal extract из первого реального enterprise-проекта (Stage 1 closure):

- `README.md` — kit pitch + install + structure
- `docs/PHILOSOPHY.md` — 6 принципов (минимальный контракт, AI пишет/человек читает, decisions vs ADR, evidence > claims, долги явные, Rule of Three)
- `templates/CLAUDE.md` — минимальный bootstrap для нового проекта
- `templates/.planning/STATE.md` — skeleton с placeholders
- `templates/.planning/README.md` — структура
- `templates/.planning/stages/x-debts.md` — backlog template
- `templates/.planning/stages/_template/VERIFICATION.md` — evidence acceptance
- `templates/.planning/stages/_template/DECISIONS.md` — micro-decisions log
- `scripts/init-planning.sh` — bash installer (idempotent, safe)
- LICENSE (MIT)
