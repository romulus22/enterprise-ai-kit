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

## Почему файлы в репо, а не «глобальная память агента»

Глобальная память агента (AGENTS.md в home dir, conversation history, embeddings) — субъективна и не разделяется между:

- твоей командой,
- разными агентами (Claude / GPT / Gemini),
- разными сессиями того же агента после рестарта.

Файлы в репо:

- Видны тебе и команде, можно ревьюить и редактировать.
- Переживает любой context reset.
- Доступен любому AI-агенту (Claude Code, Cursor, Cline, OpenCode).
- Версионируется через git — видно эволюцию decisions.

## Принципы

### 1. Минимальный контракт

Один файл (`STATE.md`) обязателен. Остальные опциональны. Не требуется ни конфигурация, ни installer, ни плагины.

### 2. AI пишет, человек читает

`.planning/` файлы заполняются агентом по ходу работы. Человек ревьюит в PR. Это не «ещё одна доска задач» в которую human вручную загружает контекст — это extract из работы, который агент сам сохраняет.

### 3. Decisions vs ADR

ADR — для архитектурных decisions с реальным trade-off (выбор Kafka vs RabbitMQ, выбор Drizzle vs Prisma). Immutable, big.

DECISIONS.md per stage — для микро-decisions, которые тоже важны но не дотягивают до ADR:

- «выбрали GZIP вместо LZ4 потому что lz4-asm WASM не грузится на Node 18+»
- «imagePullPolicy: Always пока tag mutable, retro-fix через SHA-tags»

Разные жанры — разные файлы.

### 4. Evidence > Claims

VERIFICATION.md содержит actual request/response/output, не «smoke прошёл». Через 3 месяца ты не вспомнишь что именно проверял — а файл скажет точно.

### 5. Долги явные

`<major>.x-debts.md` — backlog архитектурных shortcut-ов с **effort estimate** и **when-to-fix**. Не оптимизирует за тебя, но не даёт забыть.

### 6. Rule of Three (для concrete templates / scripts)

Generalize только то что уже применено трижды. До этого — копируй вручную. Pre-mature framework хуже чем no framework.

**Исключение:** см. §10 — patterns extracted from comparative analysis могут быть добавлены раньше, с пометкой «experimental».

### 7. Plan before code — всегда SUBPLAN

(Добавлено в Iteration 2.)

Workflow:

1. Декомпозировать подэтап в `SUBPLAN.md`: scope, decisions, edge cases, dependencies, acceptance criteria
2. Согласовать с user
3. **Только потом** — реализация
4. По ходу — DECISIONS.md append
5. По завершении — VERIFICATION.md + STATE.md update + долги в `<major>.x-debts.md`

Чат-список scope не оставляет paper trail для будущих сессий, недосматривает edge cases, не фиксирует trade-offs. Если поймал себя на «сейчас сделаю X, Y, Z» в чате — стоп. Это план должен быть в SUBPLAN.md.

### 8. Lifecycle artifacts (rotate when big)

(Добавлено в Iteration 2.)

`STATE.md` живой, но не безразмерный. Когда > 200 строк / > 30KB — rotate в `.planning/archive/STATE-YYYY-MM-DD-context.md` (snapshot полной картины), переписать STATE.md в slim:

- активная фаза + актуальная prod-картина + указатели
- убрать: commit tables закрытых stages, lessons (вынести в `docs/lessons-*.md`)

Иначе сам STATE.md становится источником context rot — ровно той проблемы что kit решает (paradoxal failure mode).

### 9. Lessons by abstraction level

(Добавлено в Iteration 2.)

Lessons learned split по уровню абстракции:

- **`docs/lessons-technical.md`** — language / framework / db / infra / CI quirks (искать «помню что было про X в NestJS / Drizzle / Karapace»)
- **`docs/lessons-process.md`** — workflow / planning / communication discipline rules (искать «помню что было про план / commit / push»)

В STATE.md только pointer на оба файла, не дублировать.

### 10. Audit close-out tracking

(Добавлено в Iteration 2.)

Архитектурные критики (internal или external) хранятся в `.planning/critiques/YYYY-MM-DD-critique.md` (immutable). После обработки findings — `.planning/critiques/YYYY-MM-DD-status.md` (living) с дифференциальной таблицей: каждое finding → текущий статус (CLOSED / PARTIAL / OPEN / Documented).

Без status tracker'а следующая критика = full re-scan тех же тем. С tracker'ом — дифференциально ищется **новое**, время аудита снижается на 50-70%.

### 11. Comparative extraction log

(Добавлено в Iteration 2.)

Помимо §6 (Rule of Three для конкретных templates), kit может расширяться через **comparative analysis** — когда kit-owner провёл structured review против external framework (GSD, Cline, SpecKit, etc.). Если comparative analysis выявил universal pattern которого в kit нет — добавляется **только** при подтверждении хотя бы 1-м реальным применением в kit-owner's own project (eat-your-own-dogfood test).

Если pattern звучит хорошо но не применён даже автором — НЕ в kit (anti-pattern «фреймворк без user'а»). Tracking — в `CHANGELOG.md` (entry per Iteration с явным указанием what was extracted from what + где первое применение).

### 12. Что НЕ решает этот kit

- **Автоматическое выполнение задач** — это про GSD, AutoGPT, OpenHands. Тут только state.
- **Multi-agent оркестрацию** — главный агент сам управляет своими subagents через свои tools.
- **Project management** — Jira, Linear, GitHub Issues остаются на своих местах. `.planning/` не дублирует issue tracker.
- **Tracking времени, sprint planning, retros команды** — это про человеческий process, не AI workflow.

Если твоя проблема в чём-то из списка выше — kit тебе не нужен, бери специализированный инструмент.

## Origin сравнение с GSD

**GSD-redux** (https://github.com/open-gsd/get-shit-done-redux) — полноценный framework: 33 specialized agents, 67 commands, ~70 workflows, ~38 templates, npm-пакет, multi-runtime support, CLI tools, SDK. Сильно проработан под solo-dev workflow «Claude Code пишет за меня».

Этот kit — минимальный extract одной practice из реального опыта. Никакой ритуальности, никаких namespace meta-skills, никакого `/gsd-*` команд-аппарата.

### Что заимствовано из GSD-redux после Iteration 2

- Context engineering как central tenet (§8 Lifecycle artifacts)
- STATE.md YAML frontmatter (machine-readable summary для быстрого восстановления после compact)
- Drift-control test pattern (адаптировано как minimal bash script)
- Atomic verification step как distinct artifact (уже было в kit как VERIFICATION.md, усилено §7 — план обязателен)

### Что сознательно НЕ заимствовано из GSD-redux

- `--dangerously-skip-permissions` / yolo mode — для enterprise / regulated environment недопустимо
- 67 commands surface (они сами признали через namespace meta-skills что это complexity overload)
- npm package / installer как distribution — file-based через git Sufficient
- 6-step rigid loop (new-project → discuss → plan → execute → verify → ship) — just-in-time SUBPLAN per substage гибче для распределённых систем
- Phase = SaaS feature unit — натягивание на enterprise / distributed system stage decomposition (lease, RLS, sharding — это слои, не features)

## Iterations log

См. `CHANGELOG.md` для полной истории. Краткое summary:

- **Iteration 1 (2026-05-16)** — minimal extract из первого реального enterprise-проекта. 11 файлов: CLAUDE.md, STATE.md, VERIFICATION.md, DECISIONS.md, x-debts.md, init-planning.sh, PHILOSOPHY.md, README.md.
- **Iteration 2 (2026-05-24)** — comparative analysis vs GSD-redux. Extracted: SUBPLAN.md template, STATE.md lifecycle (archive/ + YAML frontmatter), critiques/ tracker, lessons-{technical,process} split, drift-control script skeleton. Philosophy расширена до 12 принципов. **Не вошло** (не прошло eat-your-own-dogfood test): named subagent prompts (docs/agents/) — отложено до подтверждения 1-м реальным применением.
