# vehicle_cost_tracker — структура `.env`

Тільки імена змінних і призначення. Без значень і секретів. Файли `.env` /
`.env.production` у `.gitignore`, локально в репозиторії відсутні.

## `.env` (dev)

| Змінна          | Призначення |
|-----------------|-------------|
| `VITE_USE_MOCK` | `true`/`false` — використовувати mock JSON-дані замість реального API (поки Django-бекенд не готовий/не запущений локально) |
| `VITE_API_BASE` | Базовий URL API, напр. `http://localhost:8001/api` — адреса Django-бекенда (`vehicle_tracker_api`) для dev-режиму. **Порт 8001, не 8000** — 8000 на цій машині зайнятий іншим проєктом користувача (`rubin_project`), 2026-09-28. |
| `VITE_TELEGRAM_BOT_USERNAME` | Username Telegram-бота без `@` (напр. `driver_car_bot`) — використовується в `AuthModal.tsx` і `DriverMiniApp.tsx`, щоб показати незареєстрованому користувачу посилання `https://t.me/{username}` на бота реєстрації. Виявлено в коді 2026-08-24, раніше ніде не документувався. |

## Прод (аргументи збірки у `Dockerfile`, файлу `.env.production` більше немає)

| Змінна          | Призначення |
|-----------------|-------------|
| `VITE_USE_MOCK` | `false` — у продакшні завжди реальний API |
| `VITE_API_BASE` | Абсолютний URL API (`https://warehouse.mom/api`); відносний шлях ламає `new URL()` у `src/api/config.ts` |
| `VITE_TELEGRAM_BOT_USERNAME` | `driver_car_bot` |

## GitHub Actions (не `.env`, а `Settings → Secrets and variables → Actions`)

| Назва | Тип | Призначення |
|-------|-----|-------------|
| `DEPLOY_SSH_KEY` | secret | Приватний SSH-ключ деплою на хост rubin |
| `DEPLOY_KNOWN_HOSTS` | secret | Відбиток ключа хоста для `known_hosts` |
| `DEPLOY_HOST` | variable | Адреса хоста |
| `DEPLOY_USER` | variable | Користувач SSH |
| `DEPLOY_ENABLED` | variable | `true` вмикає деплой при push у `main` |

Примітка з гайду (Крок 4.4): секрети деплою — це окрема сутність від
`.env` застосунку. `.env` читає сам React-застосунок у браузері/збірці;
GitHub Actions secrets використовує тільки workflow під час деплою.
