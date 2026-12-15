FROM node:26-alpine AS dependencies

WORKDIR /app

RUN npm install --global corepack@0.37.0 && corepack enable pnpm

COPY package.json pnpm-lock.yaml ./
RUN pnpm install --prod --frozen-lockfile

FROM node:26-alpine
WORKDIR /app

COPY --from=dependencies /app/node_modules ./node_modules
COPY package.json ./
COPY src ./src

USER node
CMD ["node", "src/bot.js"]
