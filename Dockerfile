FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
# VITE_API_BASE має бути абсолютною адресою: src/api/config.ts розбирає її
# через new URL(), і відносний "/api" зламає застосунок під час запуску.
ARG VITE_API_BASE=https://warehouse.mom/api
ARG VITE_USE_MOCK=false
ARG VITE_TELEGRAM_BOT_USERNAME=driver_car_bot
ENV VITE_API_BASE=$VITE_API_BASE VITE_USE_MOCK=$VITE_USE_MOCK VITE_TELEGRAM_BOT_USERNAME=$VITE_TELEGRAM_BOT_USERNAME
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 8080
