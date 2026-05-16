# Stage {{N}} — Verification log

**Date:** {{DATE}}
**Environment:** {{ENV}}
**Build / revision:** (image SHA, helm rev, commit)

## Acceptance criteria

| # | Критерий | Статус | Evidence |
|---|---|---|---|
| 1 | (пример) POST /api/X → 201 + side-effect Y | PASS | §1 ниже |
| 2 | (пример) Edge case Z обрабатывается | PASS | §2 ниже |

## §1. (имя сценария)

### Request
```
(пример curl / HTTP request)
```

### Response
```json
(пример actual response, не "200 OK")
```

### Side effects
(пример: запись в БД, событие в очередь, файл в S3 — с конкретным id / content)

## §2. (имя сценария)

(аналогично)

## Не покрыто (вне scope этой stage)

(список scenarios которые ОСОЗНАННО не тестировали — чтобы будущая сессия знала границу)
