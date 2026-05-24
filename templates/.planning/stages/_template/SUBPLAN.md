# Stage {{N}} — SUBPLAN

> План **до** начала реализации подэтапа. Согласовать с пользователем (или получить «утверждено, выполняй до конца»), потом приступать к коду.
>
> **Зачем:** чат-список scope не оставляет paper trail для будущих сессий, недосматривает edge cases, не фиксирует trade-offs. SUBPLAN.md — обязательная страховка от «начали писать → застряли → забыли почему именно так».
>
> Extract из enterprise-ai-kit Iteration 1+2. См. PHILOSOPHY.md §«Plan before code».

---

## 0. Контекст и не-цели

### 0.1. Зачем этот подэтап

(1-2 параграфа: какую бизнес/архитектурную задачу решаем; что произойдёт **если не сделать**)

### 0.2. Что входит в scope

| Sub-step | Что | Severity | Долг (если закрывает) |
|---|---|---|---|
| **{{N}}.1** | ... | P0/P1/P2 | A-{{X}} |
| **{{N}}.2** | ... | ... | ... |

### 0.3. Что НЕ входит (отложено)

(явный список отложенного с обоснованием. Защищает от scope creep + даёт следующей сессии знать «граница тут»)

---

## {{N}}.X — (имя sub-step)

### Цель

(одна фраза, проверяемая)

### Implementation outline

(псевдокод / архитектурные diagram / ключевые файлы для изменения / dependencies)

### Acceptance criteria

- [ ] (конкретный verifiable criterion 1)
- [ ] (criterion 2)
- [ ] ...

### Cost

(small / medium / large + рабочих дней estimate)

### Файлы для изменения

- `path/to/file1.ext` (new / update)
- `path/to/file2.ext` (...)

### Зависимости

- (sub-step / другой stage / external prerequisite)

---

## Очерёдность и зависимости

```
{{N}}.1 ──┐
          ├─→ {{N}}.4
{{N}}.2 ──┤
{{N}}.3 ──┘
```

**Параллельные ветки:** ({{N}}.1 + {{N}}.2 + {{N}}.3 — независимые)

**Реалистичный timeline:** ({{X}} calendar weeks / {{Y}} working days)

---

## Решения и trade-offs

(для будущих DECISIONS.md — что выбрали vs альтернативы)

| Decision | Выбрано | Alternative | Rationale |
|---|---|---|---|
| ... | ... | ... | ... |

---

## Risks и mitigations

| Risk | Probability | Impact | Mitigation |
|---|---|---|---|
| ... | low/med/high | low/med/high | ... |

---

## Что обновляется по факту done

- STATE.md (active phase → next)
- {{major}}.x-debts.md (закрытые долги CLOSED, новые если появились)
- DECISIONS.md (новые D-N если были в ходе работы)
- VERIFICATION.md (создан с evidence)

---

## Связи

- **Источник:** (ссылка на критику / inцидент / прямой запрос пользователя)
- **Зависит от:** (другие stages / ADR / external prerequisites)
- **Блокирует:** (что нельзя делать пока этот не done)
- **Закрывает долги:** A-..., S-..., O-...
- **Создаёт:** (новые ADR / packages / capabilities)

**Last updated:** {{DATE}} {{HH:MM}} {{TZ}}.
