# Oricode Eclipse Plugin — Releases

Public download-only repository for the **Oricode AI** Eclipse plugin.
Product source lives in a separate private repo; this repo contains **only** distributable artifacts.

## Install

1. Download the latest bundle: **[oricode-ai-plugin.zip](https://github.com/Teddy-Layani/oricode-plugin-releases/releases/latest/download/oricode-ai-plugin.zip)**
2. Unzip anywhere. You get:
   - `plugins/com.oricode.eclipse.ai_*.jar` — copy into `<eclipse>/dropins/`
   - `dropins/mcp-server/oricode-mcp-server.exe` — SAP ADT MCP server (Windows)
   - `dropins/agent-host/` — Node sidecar (Claude Agent SDK)
3. Install the **SAP NW RFC SDK 7.50** yourself (see below).
4. Restart Eclipse with `-clean`.

## SAP NW RFC SDK — customer install (required for RFC transport)

The SAP NW RFC SDK is **not redistributable** — you must download it from SAP under your own S-user.

- Portal: <https://me.sap.com/notes/2573790>
- Version: **7.50** (`libsapnwrfc` + ICU 5.7 series)
- Install path: `C:\nwrfcsdk\` (Windows) — the plugin looks here at runtime.

Without the SDK the plugin still boots; only the RFC transport path is disabled.

## Latest release

See **[Releases](https://github.com/Teddy-Layani/oricode-plugin-releases/releases)**. The URL
`releases/latest/download/oricode-ai-plugin.zip` above always resolves to the most recent bundle.

## Security posture

- No source code, no API keys, no environment templates.
- A pre-commit hook rejects any bundle that carries the 5 SAP-proprietary DLLs
  (`sapnwrfc.dll`, `libsapucum.dll`, `icudt57.dll`, `icuin57.dll`, `icuuc57.dll`).
- Bundle contents are inspectable — unzip and audit before running.

## Support

Issues + questions → contact Oricode.
