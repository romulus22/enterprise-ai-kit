# enterprise-ai-kit

Минимальный starter kit для совместной работы с AI-агентом (Claude Code и совместимые) на enterprise-проектах. Решает проблему **context rot** между сессиями через persistent file-based state в репо проекта.

## Не очередной фреймворк

Это **не** конкурент [GSD](https://github.com/gsd-build/get-shit-done), Cline, SpecKit, OpenSpec. Это **2 файла + 1 директория** которые нужно скопировать в твой проект:

- `CLAUDE.md` — инструкции для AI агента при старте сессии
- `.planning/` — фактическая source of truth между сессиями

Никакого npm-install, плагинов, multi-runtime adapters, marketing-token-а. Если тебе нужен полноценный framework — бери GSD. Этот kit — для тех, кто уже имеет свой workflow и хочет добавить только дисциплину persistent state.

## Что решает

Когда сессия AI-агента кончается (context limit, /compact, рестарт) — он теряет фактическое положение проекта. Восстановление по conversation summary субъективно, теряет детали, путает версии и креды.

`.planning/STATE.md` в репо — детерминированная source of truth. Агент читает его при старте и знает: какая активная фаза, что развёрнуто в prod, последние коммиты с контекстом, известные prod-факты.

## Установка в твой проект

```bash
git clone https://github.com/<your-account>/enterprise-ai-kit.git ~/enterprise-ai-kit
cd <your-project>
bash ~/enterprise-ai-kit/scripts/init-planning.sh
```

Скрипт скопирует:
- `CLAUDE.md` (если ещё нет — иначе пропустит)
- `.planning/` структуру с templates
- Обновит `.gitignore` опционально (по запросу)

Дальше — заполняешь STATE.md под свой проект, добавляешь stages по мере работы.

## Структура `.planning/`

```
.planning/
├── README.md              ← объяснение структуры
├── STATE.md               ← где сейчас находимся (current phase + prod facts + last commits)
├── stages/
│   ├── 1.x-debts.md       ← retro-backlog по major stage
│   └── 1.3/               ← per-substage артефакты
│       ├── VERIFICATION.md  ← evidence acceptance smoke
│       └── DECISIONS.md     ← микро-решения по ходу stage
```

См. [`docs/PHILOSOPHY.md`](docs/PHILOSOPHY.md) — почему так.

## Жизненный цикл артефактов

| Артефакт | Lifecycle |
|---|---|
| `STATE.md` | Living, обновляется при closure каждого подэтапа |
| `DECISIONS.md` per stage | Append-only, immutable записи микро-решений |
| `VERIFICATION.md` per stage | Immutable, фиксируется после прохождения acceptance |
| `<major>.x-debts.md` | Living, append + переоценка приоритетов перед каждой stage |

## Origin

Извлечён из одного реального enterprise-проекта (Stage 1 closure) после изучения [GSD framework](https://github.com/gsd-build/get-shit-done) и принятия архитектурного решения **Rule of Three**:

- Phase A (сейчас) — minimal extract одного применения
- Phase B (после 2-го проекта) — generalize что повторилось
- Phase C (после 3-го) — оформить как Claude Code skills или automation

Не торопимся в Phase B/C — pre-mature abstraction разрушает kit-ы.

## Лицензия

MIT.
