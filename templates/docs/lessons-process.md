# Lessons — Process

> Высокоуровневые process discipline lessons из работы над проектом: workflow / planning / communication / collaboration.
> Дополнение к `docs/lessons-technical.md` (низкоуровневые technical quirks).
>
> Каждый lesson: ситуация → корневая причина → правило → когда применять.
>
> Extract из enterprise-ai-kit Iteration 2. См. PHILOSOPHY.md §«Lessons by abstraction level».

---

## Формат каждого lesson

### PR-{{N}}. (короткое название — какое правило сформулировали)

**Ситуация:** (что произошло, как боль проявилась)

**Корневая причина:** (что именно нарушили / какой anti-pattern сработал)

**Правило:** (формулировка нового принципа)

**Применять:** (в каких ситуациях применять; checklist если уместно)

**Memory:** `[[memory-key]]` (если есть persistent memory entry)

**Stage:** (откуда взялся; commit / retro / critique session)

---

## Примеры (универсальные patterns — оставь только релевантные твоему проекту)

### PR-1. ENTERPRISE-FIRST — никаких MVP shortcuts

**Правило:** Полное архитектурное решение в моменте дешевле, чем возврат к проблеме через недели когда контекст забыт.

- Если есть legacy-шаблон — портировать целиком, не cherry-pick
- Все edge cases с самого начала
- Discovery / retry / idempotency / observability — обязательная часть любого setup flow

### PR-2. Plan before code — всегда SUBPLAN

**Правило:** Workflow:

1. SUBPLAN.md в `.planning/stages/<N>/` — scope, decisions, edge cases, acceptance
2. Согласовать с user
3. Только после этого — реализация
4. По ходу — DECISIONS.md append
5. По завершении — VERIFICATION.md + STATE.md + долги в `<major>.x-debts.md`

Если поймал себя на «сейчас сделаю X, Y, Z» в чате — стоп. Это план должен быть в SUBPLAN.

### PR-3. Local dev loop обязателен

**Правило:** CI cycle = 5-10 минут. Local cycle (docker-compose dev stack + direct run) = 5-10 секунд. Каждая фича перед push прогоняется локально.

### PR-4. Sync stage docs vs code каждые 2 недели

**Правило:** Документация — не wish-list. Каждые 2 недели — отдельный stage «diff между `docs/architecture/` декларациями и реальным кодом». Каждое расхождение → либо implement (если декларация остаётся целью), либо update doc.

### PR-5. После push — проверять CI до окончания

**Правило:** Push → дождаться CI окончания. Fix red ДО следующей задачи. Иначе bag копится через несколько push'ей.

### PR-6. Не предлагать опросники когда правильный путь один

**Правило:** Программировать как enterprise архитектор: брать ответственность за решения. Если опросник нужен — он короткий (2 варианта) и явно объясняет trade-off.

---

**Last updated:** {{DATE}}.
