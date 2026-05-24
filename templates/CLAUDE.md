# {{PROJECT_NAME}} — инструкции для AI агента

## Обязательно при старте сессии или после /compact

1. Прочитать `.planning/STATE.md` целиком — source of truth о текущем положении проекта (YAML frontmatter в начале даёт компактное summary без чтения тела).
2. Если активная фаза имеет `.planning/stages/<N>/SUBPLAN.md` — прочитать.
3. Если есть `.planning/stages/<N>/DECISIONS.md` — прочитать.
4. При работе в технической / процессной области — прочитать соответствующий `docs/lessons-{technical,process}.md`.
5. Не дублировать факты, которые есть в STATE.md, в собственный response (как в «восстановлении контекста»). Цитировать оттуда при необходимости.

## Структура проекта (ориентиры)

- `README.md` / `docs/` — публичная документация
- `.planning/` — persistent state между сессиями (см. `.planning/README.md`)
- `.planning/archive/` — snapshot'ы STATE.md после rotation (когда STATE раздулся)
- `.planning/critiques/` — paper trail архитектурных аудитов + close-out trackers
- `docs/lessons-technical.md` + `docs/lessons-process.md` — накопленные lessons по уровням абстракции
- (добавь специфичные для своего проекта ориентиры — где лежат ADR, retros, тех. документы)

## Workflow

### ПЕРЕД началом подэтапа — план

1. Декомпозировать в `.planning/stages/<N>/SUBPLAN.md`: scope, decisions, edge cases, dependencies, acceptance criteria
2. Согласовать с пользователем (или получить явное «утверждено, выполняй до конца»)
3. **Только после этого** — реализация

Если поймал себя на «сейчас сделаю X, Y, Z» в чате — стоп. Это план должен быть в SUBPLAN.md.

### ПО ХОДУ подэтапа

- Микро-решения (не дотягивают до ADR) — append в `.planning/stages/<N>/DECISIONS.md` с *why*
- Обнаруженные shortcuts / долги — append в `.planning/stages/<major>.x-debts.md`
- Новые technical/process lessons — append в соответствующий `docs/lessons-*.md`

### ПРИ закрытии подэтапа

1. Обновить `.planning/STATE.md` (YAML frontmatter `active_phase` / `next_action` + актуальная prod-картина)
2. Создать `.planning/stages/<N>/VERIFICATION.md` с evidence acceptance (actual request/response, не «smoke прошёл»)
3. Если STATE.md > 200 строк / > 30KB — rotate в `.planning/archive/STATE-YYYY-MM-DD-stage-<N>-closure.md` + переписать STATE.md в slim
4. Commit + push (после явной команды пользователя)

### После external audit / critique session

- Полный текст → `.planning/critiques/YYYY-MM-DD-critique.md`
- Close-out tracker → `.planning/critiques/YYYY-MM-DD-status.md` (обновляется при закрытии findings)

## Build / Deploy

(добавь специфичные для своего проекта правила: build команда, deploy flow, env-ы)

## ENTERPRISE-FIRST — никаких MVP shortcuts

Если пользователь захочет MVP / startup-режим — он скажет явно. По умолчанию — full production-grade implementation.

**ЗАПРЕЩЕНО:**

- «Сделаем минимум, потом доделаем» / «MVP-версия» / «shortest path»
- Stub'ы, placeholders, TODO в prod-коде без явной заявки пользователя
- Пропуск discovery / health / error-paths / retry / idempotency / lifecycle на падениях / cleanup — «для скорости»
- Срезать углы на observability (метрики/логи/трейсы)

**ОБЯЗАТЕЛЬНО:**

- Если есть legacy-шаблон или аналог в проекте — портировать **целиком**, без cherry-pick
- Все edge cases с самого начала: auth refresh, rate-limit, multi-account, конкурентные операции, partial failures
- Retry / circuit-breaker / idempotency keys на ВСЕХ external и internal calls
- Observability: counter + histogram + structured log + trace span на каждом code path
- Tests: unit + integration + e2e перед prod

Если поймал себя на мысли «упростим для MVP» — стоп. Это анти-паттерн. Делай полное решение.

## Не делать

- Не предлагать опросники из 4 вариантов когда правильный путь один. Принимать архитектурные решения и нести ответственность. Если опросник нужен — 2 варианта с явным trade-off.
- Не задавать вопросов про очередность после утверждения плана — выполнять до конца, блокеры разруливать самому.
- После push — проверять CI до окончания. Fix red ДО следующей задачи.
- Не пушить без явной команды.
- Не коммитить без явной команды.
- (добавь специфичные для своего проекта запреты: read-only директории, не editить конкретные файлы)
