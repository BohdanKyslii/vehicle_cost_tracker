# STATE.md — Стан проєкту (Vehicle Cost Tracker, frontend)

> Оновлюється після кожної значущої сесії. Детальна хронологія —
> `CHANGES.md`. Задачі/наступний крок у форматі списку — `tasks.md`
> (цей файл — ширший наратив, `tasks.md` — короткий статус-список,
> обидва підтримуються одночасно, не дублюй сюди все з `tasks.md`).

**Останнє оновлення:** 2026-11-27

> **Спершу прочитай це.** З 2026-11-27 прод `warehouse.mom` працює на хості
> rubin: контейнер `vehicle-ui` (nginx зі статикою) за nginx репозиторію
> `rubin_wine`, деплой — push у `main` → GitHub Actions (збирає образ і
> вантажить на хост). Інструкція й відкат —
> `vehicle_tracker_api/deploy/DEPLOY_RUBIN_HOST.md`. Згадки про Raspberry Pi
> нижче описують старий стан.

---

## Поточна фаза

Frontend (`vehicle_cost_tracker`, React 19 + Vite + TanStack Query)
розгорнутий на хості rubin (`warehouse.mom`, контейнер `vehicle-ui`); до
10.2026 — Raspberry Pi. Бекенд — окремий репозиторій
`vehicle_tracker_api` (`C:\Users\b.kysliy\PycharmProjects\vehicle_tracker_api\`
на робочому ПК), Django+DRF, сесійна авторизація.

За `CODING_GUIDE.md`: **Фази 1-24 набрані в код і змержені в `main`**
(Фаза 24 — Нова Пошта, 2026-10-05), плюс робота поза нумерацією гайду
(`/panel`, категорії, доставлені товари, аналітика по авто). Короткий
статус-список — `tasks.md`.
## Що зроблено

- **Фаза 1-4** — ініціалізація, типи, лендінг (`TopNav`, `AuthModal`,
  `LandingPage`/`UnderConstruction`), git/Docker/GitHub Actions
  автодеплой.
- **Фаза 4.5** — логін/реєстрація/вихід через Django-сесію.
- **Фаза 5-11** — утиліти (включно з `parseQR.ts`), API-шар, React
  Query hooks, ui/-компоненти, layouts, `App.tsx`/маршрутизація, перша
  реальна сторінка `WaybillList`.
- **Фаза 13** — `DriverDashboard`/`EventForm`.
- **Фаза 14** — `RequireRole`/`RoleRedirect`: `/` → `LandingPage` для
  неавторизованих, роль-редирект після логіну, `/driver` і `/fleet`
  гейтяться по ролі.
- **Фаза 15** — `QRScanner` (html5-qrcode) + `parseQR.ts`, `DriverHistory`,
  групове сканування кількох накладних за один захід (2-4 на точку),
  сканер для повернення/додаткового вантажу.
- **Фаза 16** — CRUD автопарку для логіста: `FleetList`, `CarForm`
  (причіп, призначення водія, блокування полів), `DriverForm`. Статуси
  авто розширено до 5 (`pause`/`driver_downtime` додано 2026-08-28,
  той самий день бекенд паралельно виправив car-creation 400 і
  trailer 500 — див. нижче).
- **Фаза 17 (2026-08-28, ця сесія)** — компактна мобільна `CarForm`
  (короткі поля по два в рядок), редизайн `DriverDashboard` (перемикач
  режиму праворуч у картці авто, горизонтальні компактні тайли "Нова
  подія", прибрано дубльований список "Події сьогодні"), нова сторінка
  `EventDetail` (`/driver/event/:id`): групування накладних однієї
  точки заднім числом (`findEventGroup`, часове вікно 10 хв — немає
  явного зв'язку в БД), видалення помилково відсканованої/зайвої
  накладної або цілої події (два дотики замість `confirm()`), додавання
  ще однієї накладної в ту саму точку. Бекенд змін не потребував —
  `DELETE /api/route-events/<id>/` уже дозволений `IsAuthenticated` +
  `get_queryset()` водія.
- **Фаза 17.9 (той самий день) — виправлення живого тестування**:
  компактний перемикач режиму став вертикальним стеком (усе ще
  розширював картку авто); `DriverHistory`/`EventDetail` перемкнено з
  усієї історії на `useTodayEvents` (показували вчорашні події —
  заразом виправлено UTC-vs-локальна-дата баг у mock-гілці
  `fetchTodayEvents`); `useCreateRouteEvent`/`useDeleteRouteEvent`
  тепер `return Promise.all(...)` в `onSuccess` (вікно гонки давало
  іноді пройти повторному скану тієї самої накладної); `CarForm` —
  режим/статус/водій в один ряд (`grid-cols-3`). Деталі й код — Крок
  17.9 `CODING_GUIDE.md`, [[decisions.md]].
- **Telegram Mini App** — `DriverMiniApp.tsx` (`/driver-app`), логін
  через `initData`, редіректить за роллю.
- **2026-08-28 (бекенд, паралельна сесія)** — виправлено відомий
  відкритий баг "Request failed: 400" при створенні авто без причепа
  (`CarSerializer.trailer` без `required=False`, комміт `e5b5f7f`), і
  окремо баг "trailer creation always 500'd" (осиротіла колонка БД +
  неатомарний create, комміт `deb38c8`). Той самий комміт `e5b5f7f`
  також закрив [[telegram-email-account-linking-gap]] — email-реєстрація
  тепер теж створює порожній `Driver`-запис, як і Telegram-шлях.
- **2026-08-28 (ця сесія) — виправлено сам vault**: `CLAUDE.md`,
  `AGENTS_GLOBAL.md`, `AI_AGENT_CONTEXT.md`, `tasks.md`, цей файл —
  усі стверджували застарілий стан (Фаза 14-16 "не набрана", неправильний
  шлях бекенду `C:\Users\b.kisliy\...\DjangoProject\...`). Резинхронізовано
  проти реального коду.
- **Фаза 18 (2026-08-30)** — найманий транспорт: `src/api/hiredTrips.ts`,
  `useHiredTrips.ts`, `pages/hired/HiredTripList.tsx`/`HiredTripForm.tsx`
  (спільний `QRScanner`), маршрути `/hired`.
- **Фаза 19 (2026-08-30)** — місячні витрати по своїх авто:
  `src/api/monthlyCosts.ts`, `useMonthlyCosts.ts`,
  `pages/admin/MonthlyCostsList.tsx`/`MonthlyCostsForm.tsx`.
- **Фаза 20 (2026-08-30)** — `src/utils/roleAccess.ts` (`ROLE_ROUTES`/
  `rolesForRoute`, єдине джерело правди роль↔маршрут для `RequireRole`
  і навігації), гамбургер-меню в `MainLayout` фільтроване за роллю,
  `PanelHome.tsx`, `MonthlyCosts*` переїхали `pages/admin/` →
  `pages/costs/`. `/admin` навмисно не використовується як SPA-маршрут
  (nginx проксіює на Django admin) — кастомна адмінка на `/panel`.
- **Фаза 21 (2026-08-30)** — фікс `/panel` 404 (Service Worker
  denylist перенесено з `/admin` на `/panel`), уніфікація форм,
  `BulkMonthlyCostsForm.tsx`, права Postgres на `apps.logistics`.
- **Panel-management (2026-08-30, поза нумерацією гайду)** —
  `/panel/products`/`customers`/`stores` (CRUD на існуючому бекенді
  `apps.products`/`apps.customers`) і `/panel/users`
  (`UserManagement.tsx`, head-only: підтвердження реєстрацій, зміна
  ролі, деактивація, лінк Telegram-заявки до email-акаунта). Заразом
  виправлено `Product`/`Customer`/`Store` типи проти реального
  DRF-виводу — [[decisions.md]].
- **Inline-редагування накладної (2026-08-31)** — `EventDetail.tsx`
  тепер дозволяє поправити номер/дату/клієнта/одометр/палети вже
  збереженої накладної через `PATCH /route-events/:id/`
  (`useUpdateRouteEvent`), без видалення й пересканування. Підтвердження
  видалення замінено з "два дотики" на явну картку "Так, видалити"/
  "Скасувати" — [[decisions.md]].

- **`/panel/events` (адмінський CRUD подій водіїв) і масовий Excel-імпорт
  Товарів/Клієнтів/Магазинів (2026-08-31)** — обидві поза нумерацією
  `CODING_GUIDE.md`. Жодна не потребувала змін бекенду (перевірено
  дослідженням `RouteEventViewSet`/серіалізаторів products/customers) —
  деталі й обґрунтування в [[decisions.md]]. Перевірено вручну проти
  реального локального бекенду (не mock): створення події, імпорт
  клієнтів і товарів (з логістикою) — усе відпрацювало коректно.
- **Фаза 22 (2026-09-06)** — імпорт накладних з 1С, `/waybills/import`
  (`WaybillImportForm.tsx`, `apiFetchMultipart`). Гілка
  `faza-22-1c-import`, пізніше змержена в `main` (PR #19). Живий тест
  реальним файлом свідомо не проведений — ризик для прод-БД
  ([[decisions.md]]).
- **Фаза 23 (2026-09-06, наступна сесія того самого дня)** — служби
  доставки, `/carriers`: `CarrierShipmentList`/`Form.tsx` (локед-режим +
  сканування QR, той самий флоу, що `HiredTripForm`), `CarrierCostImport.tsx`
  (CSV-реєстр витрат). Бекенд (`apps/logistics`) уже був готовий і
  задеплований разом з Фазою 18 — звірений напряму з кодом. Гілка
  `faza-23-carriers`, `npm run build`+`eslint` чисті, живий тест
  (Крок 23.10) НЕ проведений з тієї самої причини, що Фаза 22.

- **2026-09-09 … 09-28 (поза гайдом)** — довідник категорій і масовий
  імпорт, видалення в довідниках, пагінація всіх списків DRF, реальний
  реєстр накладних (`/waybills`, `WaybillDetail` з призначенням каналу,
  `/waybills/unassigned`), хаб аналітики й `/analytics/cars` (витрати,
  вага/об'єм, грн/кг, грн/м³), паливо в місячних витратах,
  `/panel/delivered-products` для поступового заповнення ваги/габаритів.
- **Фаза 23-24 (2026-10-04 … 10-05)** — служби доставки: ручне введення
  накладних, імпорт реєстру НП (`/carriers/import-shipments`), імпорт
  вартості з повного звіту НП (`/carriers/import-costs`), звірка
  `/analytics/carriers`.
- **2026-10-05** — після деплою прод API віддавав 502; згодом з'ясувалось,
  що зламався сам Pi, дані на ньому втрачено.
- **2026-11-06** — підготовлено перенесення на хост rubin (гілка
  `feat/deploy-rubin-host`: `nginx.conf` з API за іменем контейнера,
  `VITE_*` як аргументи збірки, образ збирає GitHub Actions).
- **2026-11-27** — `README.md` (був шаблоном Vite) і `CLAUDE.md`
  переписано під реальний проєкт; `.gitignore` доповнено (`*.bak`,
  дампи, PDF у `documents/`); додано `.dockerignore` (ідентичний гілці
  переносу); `documents/start_page/` (статичний прототип лендінгу з
  07.2026, ніде не використовується) прибрано з git, лишено на диску.

- **2026-11-27: прод перенесено на хост rubin.** `feat/deploy-rubin-host`
  злито в `main`; `VITE_*` вшиті в `Dockerfile` (`https://warehouse.mom/api`,
  бот `driver_car_bot`); у фронтенду власний deploy-ключ. Сертифікат Let's
  Encrypt `warehouse.mom` + `www`, nginx — MR у `rubin_wine`. Деталі —
  `vehicle_tracker_api/task_description/STATE.md`.

## Наступні кроки

1. 🔴 **Завершити перенос** (`tasks.md`): паролі акаунтів, перевірка входу й
   Mini App водія (`/driver-app`, URL у `@BotFather`), прибрати тунель
   Cloudflare і секрет `PI_SSH_KEY`.
2. Дозалити дані, яких немає в БД: накладні після 08.09.2026, відправлення
   перевізників після 30.09.2026, вартість НП (`/carriers/import-costs`,
   імпорт 05.10 був лише на Pi).
3. Відкладено: пошта на домені `@warehouse.mom` (cPanel) — окрема зміна
   DNS, див. `tasks.md`.
4. Аналітика `hired`/`companies`/`categories`/`products`/`customers` і
   `/waybills/returns` — досі `PlaceholderPage`.
5. Офлайн-режим водія — `OFFLINE_MODE_GUIDE.md`, не розпочато.

## Відомі блокери

- Раніше двічі губили маршрут `/driver-app` і `src/api/cars.ts` при
  рефакторингах `App.tsx` — позначено коментарем `⚠️ НЕ ВИДАЛЯТИ`,
  звіряти при кожному великому переписуванні `App.tsx`.
- `src/mocks/*.json` містять реальні дані компанії (держномери, ПІБ
  водіїв, накладні 1С), а репозиторій публічний — вирішити, чи
  замінити їх на вигадані (повне видалення з історії потребує
  переписування git-історії).
