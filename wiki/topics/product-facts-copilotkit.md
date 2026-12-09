---
title: OpenBot - product facts, CopilotKit OpenBot
review_by: 2027-03-09
---

# OpenBot - product facts, CopilotKit OpenBot

Citations of the form `path:lines` refer to github.com/CopilotKit/OpenBot at commit 77b2659e (2026-12-08, release v1.2.13). Statements from open.bot and copilotkit.ai are vendor claims.

## What it is

An "agent workspace" of Bots, CopilotKit's name for AI coworkers. A Bot has eight surfaces: conversations, routines, memory, skills, apps, computer, approvals and activity (`README.md:387-402`, `docs/how-openbot-works.md:9-18`).

- **Desktop** is a frontend plus a container backend on the laptop; without Docker it installs Podman (`README.md:42`, `docs/desktop-install.md:221-222`). It asks for 4 CPUs and 4 GiB free and raises the Podman machine to 6 CPUs and 8 GiB (`desktop/src-tauri/src/machine_size.rs`).
- **Server**: the workspace API, the policy gateway, the model gateway and the built-in Bot runtime ship as a signed image `ghcr.io/copilotkit/openbot` and a Helm chart. Since 1.1.0 the repository no longer contains the server's source or the chart (`CHANGELOG.md:5102-5104`, `5718-5724`). A single container needs 2 GB, 4 GB recommended (`docs/deployment.md:91-104`); the Kubernetes evaluation requests about 3.15 vCPU, three t3.large nodes on EKS (`README.md:129`).
- **OpenBot Cloud** at my.open.bot since 1.2.0.

## Bots and engines

- A built-in Bot runs on the TypeScript LangGraph engine; other bundled engines are Python LangGraph, the Claude Agent SDK, the OpenAI Agents SDK, and plan engines for Claude and ChatGPT subscriptions (`README.md:462-489`, `546`; `docs/configuration.md:91-106`).
- Any AG-UI endpoint can be a Bot: Mastra, Microsoft Agent Framework, Amazon Bedrock AgentCore, Claude Managed Agents and others (`README.md:81-83`, `448`). A brought agent keeps its own tools outside OpenBot's approval policy (`docs/approvals.md:84-87`).
- Each built-in Bot has a default model and thinking level; the composer can switch per conversation; admins can allow only listed models; a subagent can use another model; up to five subagents (`CHANGELOG.md:4314`, `docs/configuration.md:402-404`, `1122-1126`; vendor blog).

## Computers

- By default each person gets one container with a folder and a browser profile per Bot. "Isolated" gives a Bot its own container (a Business feature per the vendor). `COMPUTER_RUNTIME=runsc` runs them under gVisor (`README.md:441`).
- On Kubernetes, `computers.mode: sandbox` gives one computer per person; shared mode carries the warning "a command one Bot runs can read another person's files" (`README.md:146`; Helm values).
- A person can take the wheel of the browser at a login or a two-factor prompt; the takeover is recorded (`README.md:446`).
- Daytona, E2B, Modal, HashiCorp Vault and AWS Secrets Manager appear in a diagram's alt text only; no integration code is in the public repository (`README.md:91`).

## Apps and connectors

- Built in: Google Drive, Notion, Parallel, Exa, Firecrawl. Composio brokers "a few hundred more apps", or Arcade instead (`README.md:450`). The "thousands of connectors" in marketing is Composio's catalogue: 1,540 apps measured on 2026-09-13, of which 56 are not offered (`docs/plugins/composio.md:245-257`).
- Any remote MCP server can be added by URL (`docs/plugins/mcp-by-url.md`).
- Credentials are encrypted at rest, never returned by an API and redacted from the audit (`README.md:455`). 1Password works as autofill only, on Apple silicon, off by default (`docs/how-openbot-works.md:114-164`).

## Memory and learning

- Memory per Bot. Since 1.2.10, memories a Bot formed or read from a connected app wait for the person's approval (`CHANGELOG.md:531`).
- Automatic Learning is on by default and proposes skills; in the personal edition "Approve new skills automatically" is on by default. Learning recordings cannot be deleted from OpenBot (`docs/automatic-learning.md:3-7`, `62-79`).

## Routines

- A routine starts at a time, on an event (new e-mail, pull request) or now (`docs/how-openbot-works.md:36-48`).
- Limits: a 15-minute minimum interval, 20 enabled routines per person, switched off after 10 failures in a row. Each routine runs as its creator, and admins do not see other people's routines (`README.md:458`, `docs/routines.md:233-331`).

## Approvals and audit

- Delete, send, share, post, pay and account changes ask the person in every edition; answers are allow once, for this conversation, always, or deny (`docs/approvals.md:5-34`). Detection works by tool names and button labels (`docs/approvals.md:46-53`).
- Policies are written in Cedar, checked when saved and fail closed; CEL is still accepted for 12 months (`README.md:444`, `docs/architecture.md:46-80`).
- The gateway writes the audit row before it calls the computer; the audit at `/admin/audit` names the rule behind each refusal and exports through OpenTelemetry (`README.md:443`, `454`; `docs/configuration.md:1287`).
- The documentation contradicts itself on payments: `docs/how-openbot-works.md:88-91` says paying is always handed to the person, while `docs/approvals.md` lets a person allow it.

## Surfaces

- Live: Desktop for Mac (Apple silicon and Intel) and Windows; OpenBot Cloud on the web.
- Early access: iPhone, Android, Slack and Teams (Slack and Teams through OpenTag), SMS through Twilio (`README.md:58`; `docs/configuration.md:1128-1250`; https://open.bot/business).
- Skins change the layout to resemble other assistants: OpenDuet, OpenDots and OpenFuse (`app/src/skins/registry.ts`); a `brand.yaml` theme applies to all of them.

## Licence

- The app source is MIT: "You can fork, modify, and white-label it" (`README.md:108`).
- Every install also needs CopilotKit Intelligence (threads, memory, learning), licensed separately (`README.md:112-114`, `docs/configuration.md:59-66`):
  - laptop, personal use and experimentation: a free local licence, 30 days, renewed with `npx copilotkit@latest local renew` while the CopilotKit account is in good standing;
  - Kubernetes evaluation: a free trial licence;
  - production: a paid licence, included in OpenBot for Business.
- Without a valid licence the server does not start. Building Intelligence into one's own product needs a separate licence (https://open.bot/pricing FAQ).

## Prices (vendor, https://open.bot/pricing, read 2026-12-09)

| Plan | Price | Notes |
|---|---|---|
| Personal Desktop | Free | Self-contained on the laptop; "for development and experimentation" |
| OpenBot Cloud | 500 completed runs free, then USD 5 per user a month | Hosted by CopilotKit |
| OpenBot for Business, pay as you go | Up to USD 29 per active user a month, falling with team size (USD 20.75 at 100 users in the page's calculator) | Self-hosted or hosted, same price; active user = a named person with a production interaction that month; Bots, agents and API calls are not counted |
| Business usage charge | 5 % of model spend above USD 5,000 a month | Model bills are paid to the provider directly |
| Annual | Custom | SSO and RBAC, air-gapped installs, 24/7 support, AWS Marketplace |

Reseller and partner terms are not published [VERIFY].

## Releases and the issue tracker

- Version 1.0.0 shipped 2026-11-09; 1.1.0 closed the server source; 1.2.0 added OpenBot Cloud. Ten releases appeared from 2026-12-01 to 2026-12-08 (`CHANGELOG.md`; GitHub releases).
- 395 issues, 296 by people, with few comments each; the repository is maintainer-driven (GitHub API, 2026-12-09).
- Issue #1854 proposes forking v1.0.3, the last fully MIT version; #3031 calls the product "ClosedBot".

## Known limits

| Limit | Source |
|---|---|
| The server is a closed image: the policy engine, gateway and licence check cannot be reviewed in source | `CHANGELOG.md:5718-5724` |
| The local Intelligence licence must be renewed every 30 days with a CopilotKit account | `README.md:324-326` |
| Setup assumes an engineer: Docker or Podman, Bun 1.4 or later, Helm | fluf.bot review; `docs/development.md` |
| ChatGPT plan sign-in does not finish; a ChatGPT plan Bot stops before answering (open) | issues #2259, #1690 |
| Podman machine crashes on macOS 26.6.2; Windows container storage errors (open) | issues #2464, #2461, #2445 |
| Drive questions fail behind an OpenAI-compatible gateway (open) | issue #3018 |
| Gemini 3 and 4 fail after the first tool call (open) | issue #2363 |
| With local models, tool calls printed as text while the run returned HTTP 200; a newer Bun hung the server | Blackwellboy, X article, 2026-08-21 (alpha period) |
| On macOS the installer wrote into Synthetify OpenBot's folder of the same name, failed twice, and needs 40 GB on the internal disk with no choice of location; the tester gave up | Flyke video, 2026-12-05 |
| A take-over request that nobody answered in time let the Bot carry on with a wrong choice | Tengency AI video, 2026-11-01 |
| Skills proposed from chats are approved automatically by default | Universe of AI video (sponsored by CopilotKit); `docs/automatic-learning.md:62-79` |
