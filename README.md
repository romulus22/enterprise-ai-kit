# enterprise-ai-kit

Минимальный starter kit для совместной работы с AI-агентом (Claude Code и совместимые) на enterprise-проектах. Решает проблему **context rot** между сессиями через persistent file-based state в репо проекта.

**Версия:** v0.2.0 (Iteration 2 — extracted patterns from GSD-redux comparative analysis). См. [CHANGELOG.md](CHANGELOG.md).

## Не очередной фреймворк

Это **не** конкурент [GSD-redux](https://github.com/open-gsd/get-shit-done-redux), Cline, SpecKit, OpenSpec. Это **файлы и директории** которые нужно скопировать в твой проект:

- `CLAUDE.md` — инструкции для AI агента при старте сессии (ENTERPRISE-FIRST + workflow + не делать-списки)
- `.planning/` — фактическая source of truth между сессиями (STATE / SUBPLAN / VERIFICATION / DECISIONS / debts / critiques / archive)
- `docs/lessons-{technical,process}.md` — extracted lessons по уровням абстракции
- `scripts/docs-parity-check.sh` — minimal drift control docs vs реальный код

Никакого npm-install, плагинов, multi-runtime adapters, marketing-token-а. Если тебе нужен полноценный framework — бери GSD-redux. Этот kit — для тех, кто уже имеет свой workflow и хочет добавить только дисциплину persistent state.

## Что решает

Когда сессия AI-агента кончается (context limit, /compact, рестарт) — он теряет фактическое положение проекта. Восстановление по conversation summary субъективно, теряет детали, путает версии и креды.

`.planning/STATE.md` в репо — детерминированная source of truth. Агент читает его при старте и знает: какая активная фаза, что развёрнуто в prod, последние коммиты с контекстом, известные prod-факты.

## Установка в твой проект

```bash
git clone https://github.com/romulus22/enterprise-ai-kit.git ~/Documents/enterprise-ai-kit
cd <your-project>
bash ~/Documents/enterprise-ai-kit/scripts/init-planning.sh
```

Скрипт скопирует:

- `CLAUDE.md` (если ещё нет — иначе пропустит)
- `.planning/` структуру с templates (STATE.md, archive/, critiques/, stages/_template/)
- `docs/lessons-{technical,process}.md` skeletons
- `scripts/docs-parity-check.sh`

Дальше — заполняешь STATE.md под свой проект, добавляешь stages по мере работы.

## Структура

```
.planning/
├── README.md              ← объяснение структуры
├── STATE.md               ← где сейчас находимся (slim + YAML frontmatter)
├── archive/               ← snapshot'ы STATE.md после rotation
├── critiques/             ← paper trail архитектурных аудитов + close-out trackers
└── stages/
    ├── <major>.x-debts.md ← retro-backlog по major stage
    ├── _template/         ← skeleton для новых stages (SUBPLAN, VERIFICATION, DECISIONS)
    └── <N>/               ← per-substage артефакты
        ├── SUBPLAN.md     ← план ДО реализации (согласовать с user)
        ├── DECISIONS.md   ← микро-решения по ходу
        └── VERIFICATION.md ← evidence acceptance после

docs/
├── lessons-technical.md   ← language / framework / db / infra quirks
└── lessons-process.md     ← workflow / planning / discipline rules

scripts/
└── docs-parity-check.sh   ← minimal drift control docs vs реальный код
```

См. [`docs/PHILOSOPHY.md`](docs/PHILOSOPHY.md) — почему так.

## Жизненный цикл артефактов

| Артефакт | Lifecycle | Trigger |
|---|---|---|
| `STATE.md` | Living + rotate when > 200 строк | При закрытии каждого подэтапа; rotate в archive/ при разрастании |
| `stages/<N>/SUBPLAN.md` | Immutable после согласования (поправки → новый sub-substage) | Перед началом подэтапа |
| `stages/<N>/DECISIONS.md` | Append-only | По ходу подэтапа при микро-решениях |
| `stages/<N>/VERIFICATION.md` | Immutable после прохождения | После acceptance подэтапа |
| `stages/<major>.x-debts.md` | Living, append + переоценка | По ходу; перед каждой stage |
| `critiques/YYYY-MM-DD-critique.md` | Immutable | После architecture critique session |
| `critiques/YYYY-MM-DD-status.md` | Living | По мере закрытия findings |
| `archive/STATE-YYYY-...md` | Immutable snapshot | При rotation STATE.md |
| `docs/lessons-*.md` | Append-only | При новых lessons по ходу работы |

## Origin

Извлечён из реальных enterprise-проектов через серию итераций:

- **Iteration 1 (2026-05-16)** — minimal extract из 1-го проекта (Stage 1 closure). 11 файлов.
- **Iteration 2 (2026-05-24)** — comparative analysis vs GSD-redux. Расширено: SUBPLAN.md template, archive/, critiques/, lessons split, STATE.md YAML frontmatter, drift-control script. Philosophy расширена до 12 принципов.

Принят архитектурный механизм **comparative extraction** (PHILOSOPHY §12) — kit расширяется когда:

1. Pattern применён трижды в разных проектах (Rule of Three, §6) **или**
2. Pattern выявлен structured comparative analysis vs external framework (§12)

Не торопимся за GSD-redux — kit намеренно остаётся минимальным, без npm/CLI/multi-runtime overhead.

## Лицензия

MIT.
