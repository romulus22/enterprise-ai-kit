---
eaikit_state_version: 1.0
project: {{PROJECT_NAME}}
active_phase: {{ACTIVE_PHASE}}
active_substage: null
next_action: null
next_phases: []
progress:
  total_substages: null
  completed_substages: null
  percent: null
last_updated: {{DATE}}
---

# STATE — current position in {{PROJECT_NAME}}

> **Source of truth для AI агента после context reset / compact / новой сессии.**
> Перед любым ответом по проекту, прочитай этот файл целиком + ссылки ниже.
>
> **Принцип slim STATE:** только активная фаза + актуальная prod-картина + указатели. Историческое содержимое — в `.planning/archive/STATE-YYYY-MM-DD-stage-X.md`. Lessons — в `docs/lessons-*.md`. Долги — в `.planning/stages/<major>.x-debts.md`.

---

## Текущая фаза

**Активная:** {{ACTIVE_PHASE}} — {{ACTIVE_PHASE_DESCRIPTION}}

**Под-этап:** (заполни если активный — `<N>.X`, ссылка на SUBPLAN)

**Источник:** (что триггернуло — критика / inцидент / прямой запрос пользователя / continuation of plan)

**Предыдущая закрыта:** {{LAST_CLOSED_PHASE}} ({{LAST_CLOSED_DATE}}) — {{LAST_CLOSED_DESCRIPTION}}

## Принципиальные решения этой фазы

(если в фазе есть архитектурные decisions которые надо помнить — короткие 2-3 buллeта. Полные обоснования — в ADR / DECISIONS.md)

---

## Что развёрнуто в prod

(актуальная картина только; не история всех version'ов)

| Компонент | Версия / commit | Статус |
|---|---|---|
| (пример) k3s | v1.31.4 | Ready |
| (пример) app-service | image `:main` (commit abc1234) | helm rev N deployed |

## Известные prod-факты (актуальные операционные)

- (пример) Конкретный image SHA, который сейчас работает
- (пример) URL-ы внутренних сервисов, DNS имена
- (пример) Известные quirks инфры (host key changed, token expired, etc.)

---

## Долги (pointer)

См. `.planning/stages/<major>.x-debts.md`.

**Активные критичные** (несколько строк highlights, не дублировать весь список):

- (пример) S-2 — encryption-at-rest для credentials в БД
- (пример) A-12 — DB role separation

---

## Lessons (pointer)

Не дублировать в STATE — все lessons в:

- `docs/lessons-technical.md` — language / framework / db / infra quirks
- `docs/lessons-process.md` — workflow / planning / discipline rules

---

## Креды и контакты (where to find)

(пример) ссылки на memory или 1Password / vault записи. НЕ хранить креды в этом файле.

---

## Сразу после compact — checklist

1. Прочитать этот STATE.md целиком (если slim — <5 KB, <2 мин)
2. Прочитать `.planning/stages/<active>/SUBPLAN.md` (если активный sub-stage)
3. Прочитать `.planning/critiques/<latest>-critique.md` если активная фаза = устранение последствий критики
4. Прочитать `docs/lessons-*.md` при работе в релевантной зоне

---

## Архив

История фаз до {{LAST_ARCHIVED_PHASE}} — в `.planning/archive/STATE-YYYY-MM-DD-...md`.

---

**Last updated:** {{DATE}} ({{CONTEXT}}).
