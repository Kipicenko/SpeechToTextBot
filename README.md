# SpeechToTextBot

A Discord bot that transcribes voice messages using Yandex SpeechKit.

## Configuration

1. Copy `.env.example` to `.env` and set `BOT_TOKEN`, `CLIENT_ID` and `YA_API_KEY`.
2. Check the allowed Discord server IDs in `src/accesses.js` before starting the bot or building the image.

## Run locally

Use Node.js 26 LTS. Install Corepack once for this Node.js installation and enable pnpm.

```sh
npm install --global corepack@0.37.0
corepack enable pnpm
```

From the repository root, install the dependencies and start the bot.
Corepack downloads the pnpm version pinned in `package.json` on first use.

```sh
pnpm install --frozen-lockfile
pnpm start
```

For development, use `pnpm watch` to restart the bot when source files change.

## Docker

Docker handles the Corepack setup during the build. You only need Docker and
the configuration above to run the bot this way.

```sh
docker build -t speechtotextbot .
docker run --rm --env-file .env speechtotextbot
```

The build stage installs production dependencies using the same pinned pnpm
version. The final image runs the bot directly with Node.js.
