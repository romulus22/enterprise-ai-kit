# Philosophy

## Проблема, которую решаем

LLM-агенты теряют качество с ростом контекста (**context rot**). Когда сессия достигает 80-90% контекстного окна, агент:
- хуже следует инструкциям,
- путает версии и факты,
- забывает корректировки, сделанные в начале сессии,
- начинает галлюцинировать про прошлые decisions.

Решения двух типов:
1. **Внутри сессии** — `/compact`, дробление на subagents, periodic summary.
2. **Между сессиями** — persistent state в репо, который агент читает при старте.

Этот kit — про второе.

## Почему файлы в репо, а не "глобальная память агента"

Глобальная память агента (AGENTS.md в home dir, conversation history, embeddings) — субъективна и не разделяется между:
- twoя командой,
- разными агентами (Claude / GPT / Gemini),
- разными сессиями того же агента после рестарта.

Файлы в репо:
- Виден тебе и команде, можно ревьюить и редактировать.
- Переживает любой context reset.
- Доступен любому AI-агенту (Claude Code, Cursor, Cline, OpenCode).
- Версионируется через git — видно эволюцию decisions.

## Принципы

### 1. Минимальный контракт

Один файл (`STATE.md`) обязателен. Остальные опциональны. Не требуется ни конфигурация, ни installer, ни плагины.

### 2. AI пишет, человек читает

`.planning/` файлы заполняются агентом по ходу работы. Человек ревьюит в PR. Это не "ещё одна доска задач" в которую human вручную загружает контекст — это extract из работы, который агент сам сохраняет.

### 3. Decisions vs ADR

ADR — для архитектурных decisions с реальным trade-off (выбор Kafka vs RabbitMQ, выбор Drizzle vs Prisma). Immutable, big.

DECISIONS.md per stage — для микро-decisions, которые тоже важны но не дотягивают до ADR:
- "выбрали GZIP вместо LZ4 потому что lz4-asm WASM не грузится на Node 18+"
- "imagePullPolicy: Always пока tag mutable, retro-fix через SHA-tags"

Разные жанры — разные файлы.

### 4. Evidence > Claims

VERIFICATION.md содержит actual request/response/output, не "smoke прошёл". Через 3 месяца ты не вспомнишь что именно проверял — а файл скажет точно.

### 5. Долги явные

`<major>.x-debts.md` — backlog архитектурных shortcut-ов с **effort estimate** и **when-to-fix**. Не оптимизирует за тебя, но не даёт забыть.

### 6. Rule of Three

Generalize только то что уже применено трижды. До этого — копируй вручную. Pre-mature framework хуже чем no framework.

## Что НЕ решает этот kit

- **Автоматическое выполнение задач** — это про GSD, AutoGPT, OpenHands. Тут только state.
- **Multi-agent оркестрацию** — главный агент сам управляет своими subagents через свои tools.
- **Project management** — Jira, Linear, GitHub Issues остаются на своих местах. `.planning/` не дублирует issue tracker.
- **Tracking времени, sprint planning, retros команды** — это про человеческий process, не AI workflow.

Если твоя проблема в чём-то из списка выше — kit тебе не нужен, бери специализированный инструмент.

## Origin сравнение с GSD

GSD (Get Shit Done) — полноценный framework: 33 specialized agents, 41 reference docs, 11 hooks, npm-пакет, multi-runtime support, CLI tools. Сильно проработан под solo-dev workflow "Claude Code пишет за меня".

Этот kit — минимальный extract одной practice из своего реального опыта (1 проект). Никакой ритуальности, никаких namespace meta-skills, никакого `/gsd-*` команд-аппарата.

Если на втором проекте увидим что generalize-ится — добавим. Если на третьем — оформим как Claude Code skill. Не раньше.
