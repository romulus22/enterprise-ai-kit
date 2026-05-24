# Lessons — Technical

> Низкоуровневые technical quirks из работы над проектом: language / framework / library / infra / CI gotchas.
> Дополнение к `docs/lessons-process.md` (workflow / discipline lessons).
>
> Каждый lesson: симптом → корневая причина → решение → ссылка на commit/stage.
>
> Extract из enterprise-ai-kit Iteration 2. См. PHILOSOPHY.md §«Lessons by abstraction level».

---

## Группы (примерные категории — адаптируй под свой стек)

- **{{LANG}}** — quirks основного языка (Node.js / Python / Go / Rust ...)
- **{{FRAMEWORK}}** — quirks основного framework'а (NestJS / FastAPI / Spring / Rails ...)
- **DB / ORM** — Postgres / MySQL / Mongo + ORM специфика
- **{{MSG_BROKER}}** — Kafka / RabbitMQ / NATS / Redis Streams
- **HM / CI** — Helm / Kubernetes / Docker / Terraform / CI quirks
- **{{CLOUD}}** — AWS / GCP / Yandex Cloud / Azure специфика
- **{{TESTING}}** — testcontainers / vitest / jest / pytest quirks

---

## Формат каждого lesson

### {{PREFIX}}-{{N}}. (короткое название — что произошло)

**Симптом:** (что увидел в логе / какая ошибка / что не работало)

**Корневая причина:** (почему это произошло — конкретный механизм)

**Решение:** (что именно сделать; пример кода если короткий)

**Применять для:** (когда этот lesson релевантен — какой класс задач)

**Stage:** (номер stage в котором поймали, commit hash если есть)

---

## Пример

### NJ-1. DI guards с custom options — только через `@Inject(SYMBOL)`, не `useFactory`

**Симптом:** `TypeError: Cannot read properties of undefined (reading 'expectedToken')` в `new Guard(...)` на startup (prod crash).

**Корневая причина:** `@UseGuards(ClassRef)` триггерит auto-instantiate класса через injector минуя factory provider. `provide: ClassRef, useFactory` игнорируется.

**Решение:** Только через `@Inject(SYMBOL)` в конструкторе:

```typescript
constructor(@Inject(GUARD_OPTIONS) private readonly options: GuardOptions) {}
```

**Применять для:** всех guard'ов / pipes / interceptors с конфигурацией.

**Stage:** 1.4.6, commit `abc1234`.

---

**Last updated:** {{DATE}}.
