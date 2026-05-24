# .planning/critiques/ — paper trail для архитектурных критик/аудитов

> Сюда уходят: (a) full-text критика (внутренняя или external), (b) **close-out status tracker** для каждой критики после её обработки.
>
> Extract из enterprise-ai-kit Iteration 2. См. PHILOSOPHY.md §«Audit close-out».

## Зачем

Без status tracker'а каждая следующая критика = full re-scan тех же тем, потому что **нет дифференциальной базы** «что из прошлой критики закрылось, что осталось».

С tracker'ом: новая critique session видит за 30 секунд что из старых findings уже закрыто (commit X), что в работе (Stage Y), что отложено (Stage 2.0 gated) — и фокусируется только на дифференциальное **новое**.

## Naming convention

| Файл | Что | Lifecycle |
|---|---|---|
| `YYYY-MM-DD-critique.md` | Полный текст критики (findings + severity + rationale + actions) | Immutable после создания |
| `YYYY-MM-DD-status.md` | Tracker: для каждого finding из critique — текущий статус | Living, обновляется при закрытии findings |

## Когда создавать

- **Internal audit session** (как сегодняшняя сession) → critique + status
- **External code review / security audit** (если получаешь сторонний review) → critique + status
- **Self-retrospective** для большого закрытого stage → можно опционально (если retro имеет structured findings)

НЕ создавать для:

- Обычного code review одного PR (это PR comments, не critique)
- Сессии implementation (это DECISIONS.md per stage)
- Прохождения по custom checklist (это VERIFICATION.md)

## Структура critique.md

```markdown
# {{Project}} — критика YYYY-MM-DD

> **Дата:** ...
> **Контекст:** где в roadmap, что триггернуло аудит
> **Метод:** что прочитал, какие subagents спавнил, что НЕ покрыл
> **Severity scale:** P0 (блокер до X) · P1 (next N weeks) · P2 (Stage Y)

## 0. TL;DR
## 1. Сильные стороны
## 2. Главные риски (top-N)
## 3. Расхождения «план vs реальность»
## 4. Анти-паттерны / процесс
## 5. Top-N действий (P0/P1/P2)
## 6. Что не верифицировано (white spots)
## 7. Итоговая оценка
## 8. Связанные решения (если есть)
## 9. Ссылка на план устранения (SUBPLAN_<N>-FIX.md)
```

## Структура status.md

```markdown
# CRITIQUE YYYY-MM-DD — close-out status tracker

> **Цель:** дифференциальная база для будущих аудитов.

## P0 findings (N шт.)

| # | Finding | Status | Closed by / Notes |
|---|---|---|---|
| P0-1 | ... | ✅ CLOSED | commit / ADR ссылка |
| P0-2 | ... | ⚠️ PARTIAL | sub-stage X.Y.Z |
| P0-3 | ... | ❌ OPEN | gated до Stage N.0 |

## P1 findings (top-N)

(аналогично)

## Сводка для следующего аудита

- Закрыто: ...
- В работе: ...
- Gated: ...
- Documented only: ...
```

## Использование для следующего аудита

Перед каждой новой critique session → прочитать всё в `.planning/critiques/`. НЕ повторять закрытые findings. Найти дифференциальное **новое**.
