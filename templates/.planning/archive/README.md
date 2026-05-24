# .planning/archive/ — исторические snapshot'ы STATE.md

> Сюда уходит **полная** копия STATE.md при rotation. Slim STATE.md в `.planning/STATE.md` остаётся только с активной фазой + актуальной prod-картиной.
>
> Extract из enterprise-ai-kit Iteration 2. См. PHILOSOPHY.md §«Lifecycle artifacts».

## Когда делать rotation

`STATE.md` rotate когда:

- Файл вырос > 200 строк / > 30KB **или**
- Закрылся major stage (X.0 → X+1.0 переход) **или**
- Накопилось > 5-6 закрытых под-этапов с полной commit-таблицей внутри STATE.md

## Как делать

```bash
# 1. Snapshot полной картины перед rotation
cp .planning/STATE.md .planning/archive/STATE-$(date +%Y-%m-%d)-stage-<X.Y>-closure.md

# 2. Переписать .planning/STATE.md в slim:
#    - оставить активную фазу (новую)
#    - актуальную prod-картину (table «Что развёрнуто в prod»)
#    - текущие active debts (pointer на 1.x-debts.md + 3-5 строк критичных)
#    - pointer на archive: «история до X.Y — в archive/STATE-YYYY-MM-DD-stage-X.Y-closure.md»
#    - убрать: commit tables закрытых stages, lessons (вынести в docs/lessons-*.md)
```

## Naming convention

`STATE-YYYY-MM-DD-stage-<X.Y>-<closure|midpoint|context>.md`

Примеры:

- `STATE-2026-05-24-stage-1.5.3-closure.md` — на момент закрытия Stage 1.5.3
- `STATE-2026-08-01-stage-2.0-midpoint.md` — snapshot середины большого Stage 2.0
- `STATE-2026-12-01-major-pivot-context.md` — перед архитектурным pivot

## Что HE класть сюда

- Lessons learned (→ `docs/lessons-technical.md` + `docs/lessons-process.md`)
- Долги (→ `.planning/stages/<major>.x-debts.md`)
- Decisions (→ `.planning/stages/<N>/DECISIONS.md`)
- Verification (→ `.planning/stages/<N>/VERIFICATION.md`)

Архив = **snapshot полной STATE.md на момент времени**, не grab-bag для всего.
