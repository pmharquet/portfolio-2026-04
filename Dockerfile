# Étape de build : node, npm et vite ne servent qu'ici et ne sont pas dans l'image finale.
FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./
# --legacy-peer-deps : @eslint/js 10 et eslint 9 déclarent des peers incompatibles.
RUN npm ci --legacy-peer-deps

COPY . .
RUN npm run build

# Image finale : les fichiers statiques et nginx, sans root.
FROM nginxinc/nginx-unprivileged:stable-alpine-slim

# Correctifs Alpine (busybox, zlib) parus depuis la publication de l'image de base.
USER root
RUN apk upgrade --no-cache
USER 101

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 5173
