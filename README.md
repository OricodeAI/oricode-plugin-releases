# Oricode AI for SAP ABAP — Eclipse Plugin Releases

**Oricode AI** is an AI-native SAP development environment for Eclipse ADT and VS Code.
Describe what you want in natural language — an ABAP RAP business object, a CDS view,
a Fiori list-report, a Vue frontend that consumes your OData V4 service — and Oricode
builds it end-to-end against your real SAP system.

This repository hosts **public download artifacts** for the Eclipse plugin.
Product source is proprietary and lives in a separate private repository.

## What Oricode AI does

- **Full-stack SAP development from one natural-language prompt.** ABAP source,
  CDS views, RAP behavior definitions, service definitions, OData V4 service
  bindings, seed data, and Vue / React / Fiori frontend scaffolding — all built
  and deployed against your SAP system.
- **Real SAP protocol fluency.** Speaks ABAP Development Tools (ADT) wire
  protocol natively. Understands DDIC constraints, RAP projection contracts,
  transport handling, released-API allowlists. Reads DDIC errors in real time
  and self-corrects.
- **Cloud-aware.** Knows ABAP Cloud (S/4HANA Public Edition, embedded
  Steampunk on BTP), released APIs, DDL primitive qualification rules
  (`abap.utclong`, `abap.char(N)`), `transactional_query` vs `transactional_ui`,
  restricted object types.
- **On-prem-ready.** Also supports S/4HANA on-premise 2020+ and NW ABAP 7.5+
  with basic auth or RFC transport.
- **Runs against YOUR SAP system.** Your credentials, your transports, your
  packages. Not a sandbox, not a mock.

## Supported SAP systems

- ABAP Cloud (S/4HANA Public Edition)
- Embedded Steampunk on BTP
- S/4HANA on-premise 2020, 2021, 2022, 2023
- NW ABAP 7.5+

## Install

### Preferred — VS Code Marketplace

https://marketplace.visualstudio.com/items?itemName=OricodeAI.oricode-ai

### Eclipse Marketplace (drag-to-install)

https://marketplace.eclipse.org/content/oricode-ai-sap-abap

### Manual Eclipse install (from this repository)

1. Download the latest bundle: **[oricode-ai-plugin.zip](https://github.com/OricodeAI/oricode-plugin-releases/releases/latest/download/oricode-ai-plugin.zip)**
2. Unzip. You get:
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

Without the SDK the plugin still boots; only the RFC transport path is disabled. HTTPS still works for ABAP Cloud and S/4 on-prem.

## Free tier

- 100 AI credits per month, no card required
- Sign up at https://oricode.ai

## Demo

90-second full-stack demo: https://youtube.com/shorts/szJGf-0WtTc

Builds 9 ABAP objects (table, CDS root + projection view, BDEF root + projection,
behavior implementation class, service definition, service binding, seed runner)
plus a Vue / React / Fiori scaffold — in 12 minutes at $1.45 total AI cost, on a
real S/4 Cloud tenant.

## Latest release

See **[Releases](https://github.com/OricodeAI/oricode-plugin-releases/releases)**. The stable
`releases/latest/download/oricode-ai-plugin.zip` URL always resolves to the most recent bundle.

## Related

- Homepage: https://oricode.ai
- VS Code Marketplace listing: https://marketplace.visualstudio.com/items?itemName=OricodeAI.oricode-ai
- Eclipse Marketplace listing: https://marketplace.eclipse.org/content/oricode-ai-sap-abap
- Demo video: https://youtube.com/shorts/szJGf-0WtTc

## Security posture

- No source code, no API keys, no environment templates.
- A pre-commit hook rejects any bundle that carries the 5 SAP-proprietary DLLs
  (`sapnwrfc.dll`, `libsapucum.dll`, `icudt57.dll`, `icuin57.dll`, `icuuc57.dll`).
- Bundle contents are inspectable — unzip and audit before running.

## Support

Issues, feedback, enterprise inquiries → hello@oricode.ai

## Keywords

SAP, ABAP, ABAP Cloud, RAP, CDS, Fiori, SAPUI5, BTP, Cloud Foundry, S/4HANA,
Steampunk, OData V4, DDIC, ADT, ABAP Development Tools, AI coding assistant,
LLM, natural language programming, VS Code extension, Eclipse plugin, SAP AI,
developer productivity, code generation, RAP business object, behavior definition,
service binding, MCP, Model Context Protocol, Anthropic Claude, agent SDK.
