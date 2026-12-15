# SpeechToTextBot

A Discord bot that transcribes voice messages using Yandex SpeechKit.

## Run locally

Use Node.js 26 LTS and pnpm 12.29.0. If pnpm is missing, install it with
`npm install --global pnpm@12.29.0`.

1. Copy `.env.example` to `.env` and fill in `BOT_TOKEN`, `CLIENT_ID` and `YA_API_KEY`.
2. Check the allowed Discord server IDs in `src/accesses.js`.
3. Run `pnpm install --frozen-lockfile`.
4. Run `pnpm start` or use `pnpm watch` to restart on source changes.

## Docker

With the same `.env` file and server IDs configured, run

```sh
docker build -t speechtotextbot .
docker run --rm --env-file .env speechtotextbot
```
