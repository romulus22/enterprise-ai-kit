# .planning/ — persistent state для AI агента

Эта папка содержит **source of truth** для AI-агента (Claude Code и совместимые) после context reset / /compact / новой сессии.

Адаптация из [enterprise-ai-kit](https://github.com/romulus22/enterprise-ai-kit). Подробности — [PHILOSOPHY.md](https://github.com/romulus22/enterprise-ai-kit/blob/main/docs/PHILOSOPHY.md).

## Структура

```
.planning/
├── README.md              ← этот файл
├── STATE.md               ← где сейчас находимся (slim, YAML frontmatter + актуальная картина)
├── archive/               ← snapshot'ы STATE.md после rotation
│   ├── README.md
│   └── STATE-YYYY-MM-DD-stage-X-closure.md (по мере rotation)
├── critiques/             ← paper trail архитектурных аудитов
│   ├── README.md
│   ├── YYYY-MM-DD-critique.md (полный текст)
│   └── YYYY-MM-DD-status.md (close-out tracker)
└── stages/
    ├── <major>.x-debts.md     ← общий retro-backlog
    ├── _template/             ← skeleton для новых stages
    │   ├── SUBPLAN.md
    │   ├── VERIFICATION.md
    │   └── DECISIONS.md
    └── <N>/                   ← per-substage артефакты
        ├── SUBPLAN.md         ← план ДО реализации
        ├── DECISIONS.md       ← микро-решения по ходу
        └── VERIFICATION.md    ← evidence acceptance после
```

## Когда обновляется

| Событие | Что обновить |
|---|---|
| Начало подэтапа | `stages/<N>/SUBPLAN.md` — план **до** реализации, согласовать с user |
| Принятие микро-решения | `stages/<N>/DECISIONS.md` (append) |
| Обнаружение долга / shortcut | `stages/<major>.x-debts.md` (append) |
| Любой prod incident | `stages/<N>/DECISIONS.md` с root cause + fix |
| Закрытие подэтапа | `STATE.md` (frontmatter `active_phase` + body update) + `stages/<N>/VERIFICATION.md` |
| STATE.md > 200 строк / 30KB | rotate в `archive/STATE-YYYY-MM-DD-stage-X-closure.md` + переписать STATE.md в slim |
| External audit / critique session | `critiques/YYYY-MM-DD-{critique,status}.md` |
| Новый technical / process lesson | `docs/lessons-{technical,process}.md` (append) |

## Не дублировать с проектной документацией

| Где | Что |
|---|---|
| `README.md` / `docs/` | Публичная документация, API, onboarding |
| `docs/adr/` | Архитектурные decisions с trade-off (immutable) |
| `docs/retros/` | Retros после крупных stages |
| `docs/lessons-technical.md` | Низкоуровневые technical quirks |
| `docs/lessons-process.md` | Workflow / discipline rules |
| **`.planning/STATE.md`** | **Текущее положение между sessions** |
| **`.planning/stages/<N>/SUBPLAN.md`** | **План подэтапа до реализации** |
| **`.planning/stages/<N>/DECISIONS.md`** | **Микро-decisions, не дотягивающие до ADR** |
| **`.planning/stages/<N>/VERIFICATION.md`** | **Evidence acceptance** |
| **`.planning/critiques/`** | **Архитектурные критики + close-out trackers** |
| **`.planning/archive/`** | **Snapshot'ы STATE.md после rotation** |

Если факт можно вывести из git log + код — НЕ в .planning/. Если факт переживёт repo (например about-user) — в memory агента, не сюда.
