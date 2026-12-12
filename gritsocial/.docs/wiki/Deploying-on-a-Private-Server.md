# Deploying on a Private Server

GritSocial is built for one person or a small team and runs happily on one computer. This page is for running it on a server the team reaches over a network. It is written from the code and the notes.

## Build and run

`./build_app` builds the web client and one binary at `bin/gritsocial` with the client inside. Copy that binary, plus ffmpeg and ffprobe on the server's path, and run it. It listens on `GRITSOCIAL_ADDR`, default `127.0.0.1:8790`. Keep that default and put a reverse proxy in front of it. The `/healthz` route answers when the server is up.

## The settings it reads

`gritsocial where` prints these with whether each is set. All come from the environment.

| Variable | Default | What it does |
|---|---|---|
| `GRITSOCIAL_ADDR` | `127.0.0.1:8790` | address the server listens on |
| `GRITSOCIAL_DATA` | `data` | folder for the database, media, audio, renders and the key file |
| `GRITSOCIAL_KEY_FILE` | `secret.key` in the data folder | the 32-byte key that seals stored secrets |
| `GRITSOCIAL_PUBLIC_URL` | empty | public https address of this server, for platforms that fetch media by link and for incoming hook addresses |
| `GRITSOCIAL_FFMPEG` | `ffmpeg` | program used to mix and mux |
| `GRITSOCIAL_FFPROBE` | `ffprobe` | program used to read media facts |
| `GRITSOCIAL_OLLAMA` | `http://127.0.0.1:11434` | address of a local Ollama server |
| `ELEVENLABS_API_KEY` | none | ElevenLabs key; a key saved in Settings wins |
| `ELEVENLABS_BASE` | `https://api.elevenlabs.io` | ElevenLabs address |

Agents add `GRITSOCIAL_MCP_URL` and `GRITSOCIAL_MCP_TOKEN` on their own side. Each platform connector also reads an optional `..._BASE` address (listed in `CLAUDE.md`); leave them unset on a real server, they exist so a stand-in can replace a platform.

Back up the whole data folder together with `secret.key`. Put the key somewhere the data folder is not, if you can, so one stolen copy does not hold both.

## A public address, and why Instagram and Threads need one

Instagram and Threads do not take an upload. They fetch each picture or video from a link. So GritSocial must be reachable on the public internet at an https address, set as `GRITSOCIAL_PUBLIC_URL` (no trailing slash). An address that starts with `http://` is refused, and the Publish screen says so. Text-only Threads posts do not need it. YouTube, X, Discord, Reddit and Bluesky take uploads from GritSocial, and TikTok is a hand-off.

Only some routes need to be open to the world:

| Route | Why | Protection |
|---|---|---|
| `/public/media/<token>/<name>` | platforms fetch media | a random token valid for 15 minutes by default, stored only as a hash; unknown and expired answer the same 404 |
| `/hooks/in/<id>` | outside systems call GritSocial | a signature check; 60 calls a minute per hook; unknown and off hooks answer the same 404 |

Everything else needs a signed-in person. The OAuth sign-in for X and YouTube returns to `<address>/api/oauth/callback` in the owner's own browser session. Open GritSocial on the same address that is registered with the platform, because the callback address is built from the address in the browser.

## A reverse proxy

The proxy terminates https and forwards to `127.0.0.1:8790`. It must pass the original `Host` header and set `X-Forwarded-Proto: https`, because the sign-in callback address is built from them. A general nginx shape, not tried here:

```
location / {
    proxy_pass http://127.0.0.1:8790;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_buffering off;
}
```

Allow request bodies large enough for your video files if you upload through the browser. If you can, limit the public internet to the two routes in the table and reach everything else through a private network or a VPN; that is a suggestion, not something GritSocial enforces.

## Terminals stay off for remote users

The dock's terminals and the Claude Code chat can run commands on the server, so they are gated. A terminal opens only for an owner in a browser session on a request that comes from the same computer. Anyone reaching the server through the network gets no terminals, only the Ollama chat. The owner can allow remote terminals with the setting `agents.remote_terminals` in Settings, Agents. A request counts as local only when it arrives directly: no TLS, no forwarding header (`Forwarded`, `X-Forwarded-For` and similar), a loopback peer address and a localhost or loopback host name. A request through a proxy that sets those headers is therefore remote. Turn the setting on only if you accept that anyone signed in as an owner can then run commands on the server.

## Checks after deploying

1. Open the address, create the owner account, save the ElevenLabs key.
2. Settings, Accounts: add one account and press Check.
3. Check the public address: the Publish screen, or the `links_status` tool, says whether it is set and https.
4. Make a dry run before the first real post. See [[Publishing]].

## Related

[[Getting-Started]] · [[Publishing-Platforms]] · [[Agents-and-MCP]]
