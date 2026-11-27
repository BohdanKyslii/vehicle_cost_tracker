# vehicle_cost_tracker — інструкції для Claude Code

> ⚠️ **Прод не працює (з 10.2026):** Raspberry Pi зламався, дані на ньому
> втрачено. Єдина копія — локальна БД бекенду. Перенесення на хост rubin —
> гілка `feat/deploy-rubin-host`, інструкція
> `vehicle_tracker_api/deploy/DEPLOY_RUBIN_HOST.md`. Стан — `obsidian/STATE.md`.

## Пов'язаний репозиторій

**vehicle_tracker_api** (Django-бекенд) — один застосунок, розділений на
два репо. На робочому ПК: `C:\Users\b.kysliy\PycharmProjects\vehicle_tracker_api\`
(перевірено PowerShell 2026-11-27; шлях `C:\Users\b.kisliy\...\DjangoProject\...`,
що стояв тут раніше, на цьому ПК не існує — можливо, інший комп'ютер).
Windows-шляхи з `\` перевіряй через PowerShell (`Test-Path`), не Bash `ls`.

## Obsidian vault sync

Контекст проєкту для Obsidian-vault живе прямо в репо: `obsidian/`
(`STATE.md`, `tasks.md`, `decisions.md`, `CHANGES.md`, `CLAUDE.md`,
`AGENTS_GLOBAL.md`, `AI_AGENT_CONTEXT.md`, `env.example.md`). У vault
(`C:\Users\b.kysliy\obsidian-vault-Kyslii\`) на цю теку вказує Windows
Junction `projects\vehicle_cost_tracker`; для бекенду —
`projects\vehicle_tracker_api` (Junction на його `task_description`).

- "Онови obsidian" / "sync obsidian" — прочитай актуальний стан репо
  (git log, `CODING_GUIDE.md`, `documents/`) і перепиши файли в `obsidian/`
  напряму (Read/Write), без MCP.
- `env.example.md` — лише структура `.env` (імена змінних і призначення),
  без значень і секретів.
- Оновлюй ці файли наприкінці сесії зі значущою зміною — не відкладай.
- Якщо Junction зникне — перестворити:
  `New-Item -ItemType Junction -Path "C:\Users\b.kysliy\obsidian-vault-Kyslii\projects\vehicle_cost_tracker" -Target "<шлях-до-репо>\obsidian"`.

## Правила

- Репозиторій **публічний**: реальні бізнес-файли (Excel/CSV/PDF з 1С і НП,
  дампи БД) лише в `documents/` під `.gitignore`, ніколи не комітити.
- `CODING_GUIDE.md` — гайд для ручного набору, не changelog.
- Маршрут `/driver-app` і `src/api/cars.ts` двічі губили при переписуванні
  `App.tsx` — звіряй після кожного великого рефакторингу.
- Перед комітом: `npm run build` (включає `tsc -b`) і `npm run lint`.
