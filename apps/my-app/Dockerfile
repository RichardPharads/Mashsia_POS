# syntax=docker/dockerfile:1

FROM node:20-alpine

ARG APP_PATH=apps/my-app
ARG PNPM_VERSION=10.33.0

ENV NODE_ENV=production \
    PNPM_HOME=/usr/local/share/pnpm \
    PATH=$PNPM_HOME:$PATH \
    HOSTNAME=0.0.0.0 \
    PORT=4000

RUN apk add --no-cache bash \
  && corepack enable \
  && corepack prepare pnpm@${PNPM_VERSION} --activate

WORKDIR /workspace

COPY pnpm-workspace.yaml pnpm-lock.yaml package.json ./
COPY packages ./packages
COPY apps ./apps

RUN pnpm install --filter my-app... --frozen-lockfile

WORKDIR /workspace/${APP_PATH}

RUN pnpm build

EXPOSE 4000

CMD ["pnpm", "start", "--", "-p", "4000"]

