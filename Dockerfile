FROM node:26-alpine AS dependencies

WORKDIR /app

COPY package.json pnpm-lock.yaml ./
RUN npm install --global "$(node -p 'require("./package.json").packageManager')" \
    && pnpm install --prod --frozen-lockfile

FROM node:26-alpine
WORKDIR /app

COPY --from=dependencies /app/node_modules ./node_modules
COPY package.json ./
COPY src ./src

USER node
CMD ["node", "src/bot.js"]
