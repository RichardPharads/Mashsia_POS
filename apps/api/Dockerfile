# syntax=docker/dockerfile:1

FROM node:20-alpine

ARG APP_PATH=apps/api
ARG PNPM_VERSION=10.33.0

ENV NODE_ENV=production \
    PNPM_HOME=/usr/local/share/pnpm \
    PATH=$PNPM_HOME:$PATH

RUN apk add --no-cache bash \
  && corepack enable \
  && corepack prepare pnpm@${PNPM_VERSION} --activate

WORKDIR /workspace

COPY pnpm-workspace.yaml pnpm-lock.yaml package.json ./
COPY packages ./packages
COPY apps ./apps

RUN pnpm install --filter @mashsia/api... --frozen-lockfile

WORKDIR /workspace/${APP_PATH}


RUN pnpm build \

  && install -Dm755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh


EXPOSE 3000


ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

CMD ["node", "dist/server.js"]
