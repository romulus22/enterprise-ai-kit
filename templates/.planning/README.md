# .planning/ — persistent state для AI агента

Эта папка содержит **source of truth** для AI-агента (Claude Code и совместимые) после context reset / /compact / новой сессии.

Адаптация из [enterprise-ai-kit](https://github.com/romulus22/enterprise-ai-kit). Подробности — [PHILOSOPHY.md](https://github.com/romulus22/enterprise-ai-kit/blob/main/docs/PHILOSOPHY.md).

## Структура

```
.planning/
├── README.md              ← этот файл
├── STATE.md               ← где сейчас находимся, что развёрнуто в prod, последние коммиты
├── stages/
│   ├── <major>.x-debts.md ← общий retro-backlog
│   └── <N>/
│       ├── VERIFICATION.md  ← evidence acceptance smoke
│       └── DECISIONS.md     ← микро-решения по ходу stage
```

## Когда обновляется

| Событие | Что обновить |
|---|---|
| Закрытие подэтапа | STATE.md (current phase, последние commits) + stages/<N>/VERIFICATION.md |
| Принятие микро-решения | stages/<N>/DECISIONS.md (append) |
| Обнаружение долга / shortcut | stages/<major>.x-debts.md (append) |
| Любой prod incident | DECISIONS.md в активной stage с root cause + fix |

## Не дублировать с проектной документацией

| Где | Что |
|---|---|
| `README.md` / `docs/` | Публичная документация, API, onboarding |
| `docs/adr/` | Архитектурные decisions с trade-off (immutable) |
| `docs/retros/` | Retros после крупных stages |
| **`.planning/STATE.md`** | **Текущее положение между sessions** |
| **`.planning/stages/<N>/DECISIONS.md`** | **Микро-decisions, не дотягивающие до ADR** |
| **`.planning/stages/<N>/VERIFICATION.md`** | **Evidence acceptance** |

Если факт можно вывести из git log + код — НЕ в .planning/. Если факт переживёт repo (например about-user) — в memory агента, не сюда.
