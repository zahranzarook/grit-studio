<p align="center">
  <img src="assets/app-icon/GritNetwork-256.png" width="128" height="128" alt="GritNetwork icon: the family app icon for GritNetwork">
</p>

<h1 align="center">GritNetwork</h1>

<p align="center">
  <b>Network inspection; the network tab for your whole computer.</b><br>
  Flows, hosts and every open connection with the process behind it,<br>
  in one window with no account. Local only, and yours.
</p>

<p align="center">
  <img alt="Status: Live - v0.12.1" src="https://img.shields.io/badge/status-Live%20--%20v0.12.1-2ea043?style=flat-square">
  <img alt="Go 1.26" src="https://img.shields.io/badge/Go-1.26-00ADD8?style=flat-square&logo=go&logoColor=white">
  <img alt="TypeScript and Vite" src="https://img.shields.io/badge/TypeScript-Vite-3178c6?style=flat-square">
  <img alt="macOS, Windows, Linux" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-native-2f7bf5?style=flat-square">
  <img alt="License: Apache-2.0" src="https://img.shields.io/badge/license-Apache--2.0-3a3a3a?style=flat-square">
</p>

<p align="center">
  <a href="https://grittech.io/"><b>Download GritNetwork on grittech.io</b></a> ·
  <a href="#run-it-from-source">Run it from source</a>
</p>

<br>

<p align="center">
  <img src="docs/images/gritnetwork-hero.png" alt="GritNetwork Flows view: requests from curl to package registries and a local shop API with process, status, type and size, and the request headers and JSON body of a POST in the detail pane" width="100%">
  <br>
  <sub>Live flows through the proxy, with the selected request's headers and body.</sub>
</p>

<p align="center">
  <a href="#features">Features</a> ·
  <a href="#everything-in-the-box">In the box</a> ·
  <a href="#built-for-agents">Agents</a> ·
  <a href="#under-the-hood">Under the hood</a> ·
  <a href="#download">Download</a> ·
  <a href="#run-it-from-source">Run from source</a>
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top">
      <h3>Whole machine</h3>
      Not one page and not one proxy: every connection the computer holds, with the process that owns it.
    </td>
    <td width="25%" valign="top">
      <h3>Full detail</h3>
      Headers, bodies up to a limit, sizes, timings and the TLS that was negotiated, for each request.
    </td>
    <td width="25%" valign="top">
      <h3>Nothing leaves</h3>
      Both listeners bind loopback only unless you let a phone or another computer use the proxy, and recordings stay in memory until you save or export them.
    </td>
    <td width="25%" valign="top">
      <h3>Agent-ready</h3>
      Agents read the same recording through <code>gritnetwork mcp</code>, an MCP server with 10 tools; scripts use a token-guarded local API, and <code>gritnetwork snapshot</code> prints the connection table as JSON.
    </td>
  </tr>
</table>

<br>

## Features

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/images/gritnetwork-flow-detail.png" alt="A failed request selected in the Flows view, showing its response headers and JSON error body" width="100%">
      <br><sub>A 500 response with its headers and body.</sub>
      <h3>Every request, in full</h3>
      Click a flow to read what was sent and what came back. Opaque tunnels are still counted by host and bytes.
    </td>
    <td width="50%" valign="top">
      <img src="docs/images/gritnetwork-hosts.png" alt="The Hosts view grouping flows by host with request counts, errors, bytes sent and received" width="100%">
      <br><sub>Per-host totals, grouped by domain.</sub>
      <h3>Who it talks to</h3>
      Requests, errors and bytes each way per host. Widely documented third parties get a reading-aid label, never a verdict.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Change what passes</h3>
      Rewrite headers, addresses, status or bodies, answer from a local file, block a host, pause a request to edit it, resend any request, or slow everything to 3G. On macOS and Windows GritNetwork can point the system proxy at itself while it runs.
    </td>
    <td width="50%" valign="top">
      <h3>Find it, keep it</h3>
      Filter by status, method, type, size, time, process or host, or type <code>status-code:404</code> as in a browser's tools; search inside bodies; read JSON, HTML, images and WebSocket messages; save a session, import a HAR, copy everything as cURL.
    </td>
  </tr>
</table>

## Everything in the box

<table>
  <tr>
    <td width="33%" valign="top">
      <h4>4 views</h4>
      Flows · Hosts · Machine · Setup
    </td>
    <td width="33%" valign="top">
      <h4>Proxy</h4>
      Plain HTTP forwarding · CONNECT tunnels · TLS interception with a local root · HTTP/2 and gRPC · WebSocket messages · Passthrough patterns · Rules, breakpoints and throttling · System proxy on macOS and Windows · Upstream proxy · Capture from other devices
    </td>
    <td width="33%" valign="top">
      <h4>Formats</h4>
      Exports: HAR 1.2 and sessions of any filtered view · Imports: HAR 1.2 and sessions · Copy All as cURL: sh, PowerShell, cmd · Machine snapshot: JSON
    </td>
  </tr>
</table>

## Built for agents

```sh
./bin/gritnetwork mcp        # an MCP server on stdio for agents such as Claude Code
./bin/gritnetwork snapshot   # the machine's connection table once, as JSON
./bin/gritnetwork ca         # root certificate path, fingerprint and trust state
curl -H "Authorization: Bearer $(cat ~/gritnetwork/token)" http://127.0.0.1:8760/api/flows   # recorded flows
```

Also `/api/flows/{id}`, `/api/hosts`, `/api/machine`, `/api/export/har` and `/api/stream`. See [`AGENTS.md`](AGENTS.md).

`gritnetwork mcp` reads the running GritNetwork and starts nothing. Its 10 tools: six read flows, hosts, the machine table, the proxy and the root certificate; one exports a HAR into GritNetwork's own exports folder; three change things (clear the recording, the HTTPS choice, the passthrough list). Before those three run, and before an export, your agent's app may ask you, and GritNetwork always asks you in its own window: a dialog says what would change and offers Deny, Allow once, or Always for this tool (until GritNetwork stops). GritNetwork itself holds the change until you answer: `gritnetwork mcp` uses its own key (`<data>/agent-token`), which reaches only the routes its tools need and cannot answer the question, and only the window holds the key that can. Nothing happens unless you allow it there; with no answer in 90 seconds, or with no GritNetwork window open, the request is refused. An agent's HAR export always has secrets taken out, with no way to keep them: the values of credential headers (Authorization, Cookie, Set-Cookie and headers named like a token, key, secret, password or session), every cookie, query, form and JSON body fields with such names, the user part of every address and query parts with no name read `[redacted]`, and the file's comment lists every header, cookie, query field and body field that was redacted. Binary bodies and multipart form data are not inspected. In what an agent reads through the other tools, the Authorization, Proxy-Authorization, Cookie and Set-Cookie values read `[redacted]`; addresses and bodies there are as captured. Register it as a stdio server, for example in a project's `.mcp.json`: `{"mcpServers": {"gritnetwork": {"command": "gritnetwork", "args": ["mcp"]}}}`. The skill pack `gritnetwork-inspector` (in `.claude/skills/`, mirrored in `.agents/skills/`) teaches an agent to route a program through the proxy, trust the root, read what it sent and export a HAR.

## Under the hood

- **One binary:** a Go server with the web client embedded, plus a Tauri 2 window around the same binary for the desktop app.
- **Loopback by default:** the API and the page answer on loopback only, always; the proxy also listens on the network only while "capture from other devices" is on, for the addresses you allow. The proxy never connects to loopback through a host name.
- **Local root:** the certificate is made on first run, its private key never leaves `~/gritnetwork`, and HTTPS is opened only once you trust it.
- **Terminal panel:** View > Terminal holds shells and the agent programs this computer has: Claude Code, Codex, Cursor, Antigravity and Grok. One that is missing has an Install button that runs its maker's installer in a tab, with the command shown.
- **Updates:** through Grit Studio only. GritNetwork has no updater of its own and never checks for one.
- **Tested:** 82 Go tests and a Playwright window smoke in CI.

## Download

| Platform | Download | Release |
|---|---|---|
| macOS | [Download GritNetwork for macOS](https://grittech.io/get/gritnetwork/macos) | [GritNetwork releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formNET-v&expanded=true) |
| Windows | [Download GritNetwork for Windows](https://grittech.io/get/gritnetwork/windows) | [GritNetwork releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formNET-v&expanded=true) |
| Linux | [Download GritNetwork for Linux](https://grittech.io/get/gritnetwork/linux) | [GritNetwork releases on FormCompiler](https://github.com/nodemode-dev/formcompiler/releases?q=formNET-v&expanded=true) |

All GritNetwork builds are compiled and released from [FormCompiler](https://github.com/nodemode-dev/formcompiler); this repo holds the source. Updates come through Grit Studio, the family's app for installing and updating its apps.

## Run it from source

**Requires:** Go 1.26 and Node.js 22.

```sh
git clone git@github.com:zahranzarook/grit-studio.git
cd GritNetwork
make build          # builds the client and bin/gritnetwork
./bin/gritnetwork       # client and proxy; prints the address with this run's token
./bin/gritnetwork open  # opens that address in your browser
```

For client development, `cd web && npm ci && npm run dev` serves the client on http://localhost:5186, proxied to a running gritnetwork.

Then point a program at the proxy, for example `curl -x http://127.0.0.1:8761 http://example.com/`. Until the computer trusts the root, HTTPS is tunnelled and counted but not opened; `./bin/gritnetwork ca trust` prints the command that trusts it for your user only.

The client and API listen on 127.0.0.1:8760 and the proxy on 127.0.0.1:8761 (loopback only, unless capture from other devices is on, which adds the proxy alone on the addresses you allow; the client needs this run's session token). Settings are `GRITNETWORK_*` environment variables, such as `GRITNETWORK_DATA`, `GRITNETWORK_PASSTHROUGH` and `GRITNETWORK_INTERCEPT`; `./bin/gritnetwork help` lists them all.

> [!NOTE]
> GritNetwork is built and released for macOS, Windows and Linux. The process column in Flows is filled only where the platform reports it.

**Contributing:** branch from `main`, keep changes to source here, and leave packaging and releases to formcompiler. See [`CONTRIBUTING.md`](CONTRIBUTING.md), the [code of conduct](CODE_OF_CONDUCT.md) and [`AGENTS.md`](AGENTS.md); security problems go through [`SECURITY.md`](SECURITY.md).

## Repository

`cmd/gritnetwork/` and `internal/` (command, proxy, flow store, CA, machine view, server, rules, system proxy, MCP server, terminal engine) · `web/` (client) · `src-tauri/` (desktop window) · `.claude/skills/` (the skill pack).

Agents: [`CLAUDE.md`](CLAUDE.md), [`AGENTS.md`](AGENTS.md)

---

## Maintainers

| Maintainer | Role |
|---|---|
| [@nodemode-ai](https://github.com/nodemode-ai) (Mackin) | Owner |
| [@gbarnai](https://github.com/gbarnai) (Greg) | Co-Owner |

Code owners are set in [`.github/CODEOWNERS`](.github/CODEOWNERS).

## License

GritNetwork is licensed under the Apache License 2.0 ([`LICENSE`](LICENSE), SPDX `Apache-2.0`). Copyright 2026 NodeAgentc, Inc.
