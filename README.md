# Vehicle Cost Tracker — Frontend

React PWA для обліку транспортних витрат: екран водія (події маршруту,
QR-сканер накладних, Telegram Mini App), автопарк і місячні витрати для
логіста, реєстр накладних з 1С, найманий транспорт, служби доставки
(Нова Пошта), довідники `/panel` і аналітика.

> ⚠️ **Стан на 2026-11-27: прод не працює.** Raspberry Pi
> (`warehouse.mom`) зламався, дані на ньому втрачено. Перенесення на хост
> rubin підготовлено в гілці `feat/deploy-rubin-host` обох репозиторіїв
> (інструкція — `deploy/DEPLOY_RUBIN_HOST.md` у бекенді), ще не виконано.
> `Dockerfile`, `docker-compose.yml`, `nginx.conf` і workflow у `main`
> досі описують старий Pi.

Бекенд (Django + DRF) — окремий репозиторій
[`vehicle_tracker_api`](https://github.com/BohdanKyslii/vehicle_tracker_api).
Типи синхронізуються вручну: `src/types/index.ts` ↔ Django-серіалізатори.

## Стек

React 19 + TypeScript + Vite, TanStack Query v5, React Router v7,
Tailwind CSS v4, Recharts, `vite-plugin-pwa`, `html5-qrcode`, SheetJS
(`xlsx`) і PapaParse для імпорту файлів. Авторизація — сесія Django +
CSRF-cookie (не JWT).

## Локальний запуск

```bash
npm ci
npm run dev        # dev-сервер Vite
npm run build      # перевірка типів (tsc -b) + збірка
npm run lint
```

`.env` (не в git, структура — `obsidian/env.example.md`):
`VITE_API_BASE=http://localhost:8001/api` (бекенд на порту **8001**, не
8000), `VITE_USE_MOCK=false`, `VITE_TELEGRAM_BOT_USERNAME`.

## Документація

| Що | Де |
|---|---|
| Покроковий гайд (Фази 1-24, пишеться руками) | `CODING_GUIDE.md` |
| Поточний стан, задачі, рішення, журнал | `obsidian/STATE.md`, `tasks.md`, `decisions.md`, `CHANGES.md` |
| Специфікація (бізнес-логіка, схема, типи, маршрути) | `documents/01-08_*.md` |
| Офлайн-режим водія (не реалізовано) | `OFFLINE_MODE_GUIDE.md` |

`CODING_GUIDE.md` — сценарій для ручного набору коду, не changelog:
перевіряй, що файл існує, перш ніж вважати крок виконаним.

## Що не потрапляє в git / образ

- `.gitignore` — `.env`, `node_modules`, `dist`, реальні бізнес-файли в
  `documents/` (`*.xls`, `*.xlsx`, `*.csv`, `*.pdf`, `*.bak`), дампи БД.
- `.dockerignore` — `documents/`, `obsidian/`, `*.md`, `node_modules`,
  `.git`: у контекст збірки йде лише код.
