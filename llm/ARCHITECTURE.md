# ARCHITECTURE.md

- `src/main.rs`: tokio entrypoint.
- `src/lib.rs`: command dispatch.
- `src/cli.rs`: clap CLI and subcommands.
- `src/state.rs`: root directory, `config.json` / `keys.json`, read/write helpers, setup/status messaging.
- `src/config.rs`: oauth client settings and safe defaults.
- `src/http_client.rs`: reqwest wrapper and upstream headers.
- `src/models.rs`: request/response types, model routing, text extraction.
- `src/oauth.rs`: login flow, callback listener, token exchange and refresh.
- `src/server.rs`: HTTP server and API routes.

## command flow

`setup` writes default state files and prints an assisted manual oauth client setup guide. `login` requires `CLIENT_ID` and `CLIENT_SECRET` from `config.json`. browser login opens the system browser and captures a loopback callback on a dynamic localhost port. `login --no-browser` prints an auth url and exchanges a pasted authorization code. both flows store tokens in `keys.json`. `ask` sends one prompt through the chat route. `serve` exposes openai/anthropic-compatible endpoints on `127.0.0.1:48317` by default and proxies them to the current upstream module.

## state files

- `config.json`: oauth client settings for the login flow
- `keys.json`: per-account oauth code, refresh token, access token, expiry, last auth failure time

## endpoints

- `GET /v1/models`
- `POST /v1/chat/completions`
- `POST /v1/messages`
- `POST /v1/responses`
- `GET /status`

## notes

- streaming is not implemented.
- tool use is rejected with `NOT_IMPLEMENTED`.
- auth retry is best-effort and persists refreshed keys when requests succeed.
