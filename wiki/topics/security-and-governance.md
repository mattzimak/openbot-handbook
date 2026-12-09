---
title: OpenBot - security and governance
review_by: 2027-03-09
---

# OpenBot - security and governance

The two products sit at opposite ends. Synthetify OpenBot gives agents the computer and asks for nothing unless told to; CopilotKit OpenBot puts a policy gateway between every Bot and every action. Paths refer to the commits named on the product facts pages.

## Synthetify OpenBot

### Access levels

| Level | What the agent can do | Notes |
|---|---|---|
| Full access (default) | Everything the user account can do, with `approvalPolicy: never` | `DEFAULT_AGENT_ACCESS = "full"` and `defaultAutoApprove: true` (`packages/contracts/src/ipc-agents.ts:38`, `ipc-approvals.ts:78-81`); "Full local access is not a security boundary" (`README.md:710-718`) |
| Ask first | Asks before commands (Codex `untrusted`) | Set per agent |
| Workspace only | Writes only in the agent's folder, the shared folder and up to 32 added folders; bubblewrap on Linux, the Claude sandbox on macOS | Does not run in Docker or on some Ubuntu setups (`docs/docker.md:572-578`, issue #9746); refused since 0.63.0 where the host cannot enforce it (shaggyrs6 review) |

Only the user can widen an agent's access (`docs/architecture/agents.md:1420-1424`). Computer Use controls the whole desktop through `cua-driver`, and it is **on for every new agent**: `computerUse: true` in the agent record (`src/backend/agent-store.ts:1654`), and an agent without the field counts as enabled (`packages/contracts/src/ipc-agents.ts:44-46`). A tester on 0.52.1 saw no first-launch consent screen, although the README describes one (Agent Mode Hq video, 2026-10-29).

"Ask first" has not always meant ask first. The release notes record four gaps, each closed since:

| Release | Gap that was closed |
|---|---|
| 0.68.0 (2026-11-11) | An Ask first agent that created a new agent gave it Full access |
| 0.77.0 (2026-11-23) | A Codex agent on Ask first ran commands outside its workspace, `sudo` included, without an approval card |
| 0.79.0 (2026-11-25) | An OpenCode agent on Ask first ran commands and changed files without asking |
| 0.82.0 (2026-12-02) | With Skill learning on Ask first or Off, an agent could still save and install a skill on its own |

An engine added later may repeat the pattern, so an access level is checked by a test on the agent itself before it is trusted (see [Best practices](best-practices.md)).

### Credentials

- The app uses each tool's own login and states that it does not copy provider credentials; `XAI_API_KEY` and per-session MCP tokens are never persisted or logged (`README.md:297-299`).
- To show whether Claude is signed in, it reads the macOS keychain item "Claude Code-credentials" (or the Windows Credential Manager) in memory (`src/backend/claude-stored-sign-in.ts`). Its terms page says the opposite: "OpenBot does not read, copy or store them" (`docs/provider-terms.md:15-31`).
- Environment values for engines and custom agents are encrypted with Electron safeStorage (`docs/architecture/providers.md:1752-1878`). Agent commands can still read the engine's environment; only Codex filters variable names containing KEY, SECRET or TOKEN.
- Turns that team members send to Claude agents on a host run on the host owner's Claude login (`docs/provider-terms.md:29`). The vendor rates that "High" risk against Anthropic's terms.
- Any model proxy on the loopback interface without its own authentication is reachable by every agent that has a shell, and so is any key it adds.

### Data paths reported by users

- The Android app reached the host through the vendor's servers, not directly ([r/OpenBot_ 1xqndx1](https://www.reddit.com/r/OpenBot_/comments/1xqndx1/)); this fits a TURN relay, which is used when a direct WebRTC connection fails and can be self-hosted (`docs/self-hosting.md`).
- An agent published a page to the vendor's hosted pages instead of writing a local file, and paid image credits replaced the model's own image generation, with the switch turned back on after updates ([r/OpenBot_ 1y8t8j7](https://www.reddit.com/r/OpenBot_/comments/1y8t8j7/), one report, no maintainer reply).
- Defender and McAfee deleted the Windows installer ([r/OpenBot_ 1xtkld3](https://www.reddit.com/r/OpenBot_/comments/1xtkld3/)).

### Telemetry

- Product analytics go to the vendor's self-hosted OpenPanel without chat content (`PRIVACY.md:265-300`).
- "When analytics is off or not answered, the desktop app, the local host, the browser app and the mobile app still send basic product events and error reports", with an anonymous install id (`PRIVACY.md:504-516`). Billing events from the account service cannot be stopped from the app.

### Reliability reports that bear on data

| Report | State on 2026-12-09 |
|---|---|
| #19476 Local database recreated empty after quit; all agents, chats and routines lost | Closed |
| #20303 Routine runs end while a subagent runs and "the work is silently lost" | Open |
| #15907 Routine scheduler stops firing entirely; a restart does not help | Open, 27 reports |
| #6167 Agents disappeared from the list; their channel lost all members | Open |
| #15780 WhatsApp group stops receiving messages and files | Open, 33 reports |

The local state is `openbot.db` and the `~/OpenBot` folder; a copy of both is the only restore path.

### Windows

- Windows Security blocked unsigned helper binaries (`pi.exe`, `sherpa-onnx.node`, issues #12235, #25268, closed); Kaspersky flagged PowerShell temp scripts as a Trojan (#26105, open).
- Independent guides advise a separate Windows user or a spare PC, because sandboxing is weaker there, and checking the installer's publisher, "SYNTHETIFY LABS" (husham.com guide; @rctechmotion).

### Recent security fixes

Vault values hidden in replies (0.86.0); 180-day session expiry and patched `cross-spawn` and `ws` advisories (0.82.0); MCP server values hidden from team members and member permission checks (0.81.2) (release notes).

## CopilotKit OpenBot

### Controls

- Policies in Cedar, checked when saved, failing closed; an admin can close a kind of action entirely (`docs/approvals.md:68-74`).
- Delete, send, share, post, pay and account changes ask by default in every edition (`docs/approvals.md`).
- The audit row is written before the computer is called; the audit names the rule behind each refusal and exports through OpenTelemetry (`README.md:443`, `454`).
- With `MODEL_GATEWAY_TOKEN`, the server's model gateway adds the provider key, so no Bot container holds it (`docs/configuration.md:152`).
- Computers bind to 127.0.0.1 with a token per container (`README.md:456`); gVisor is available (`COMPUTER_RUNTIME=runsc`).
- Sign-in: Google, Microsoft, Okta, Apple, SAML, OIDC; SCIM (`README.md:452-453`). The pricing page lists SSO under the Annual plan, so licence gating is unclear [VERIFY].

### What leaves the laptop

- Model and app calls; CopilotKit account sign-in and licence renewal; model capability lookups from models.dev unless `OPENBOT_MODEL_CAPABILITIES_URL=off` (`docs/configuration.md:146`).
- Usage events to PostHog, on by default on Desktop and OpenBot Cloud, opt-in on self-hosted; `DO_NOT_TRACK` honoured (`docs/TELEMETRY.md:16-24`). A third party notes the Desktop box is pre-ticked (mausbot.com).
- Bug reports from 1.2.14, off with `OPENBOT_BUG_REPORTS=off`.
- On team installs a management agent sends a heartbeat every minute over mTLS (no conversations), and can restart workloads and run upgrades on CopilotKit-signed commands; off with `management.enabled=false` (`README.md:177-181`).
- Composio or Arcade holds the people's app accounts when connectors are brokered (`docs/plugins/composio.md:3`).

### Limits of the controls

- The server image is closed, so the gateway, the policy engine and the licence check cannot be audited in source (`CHANGELOG.md:5718-5724`).
- An agent brought over AG-UI keeps its own tools outside the approval policy (`docs/approvals.md:84-87`).
- In shared computer mode one Bot's command can read another person's files (`README.md:146`).
- Detection of risky actions works by tool names and button labels (`docs/approvals.md:46-53`), so a tool with a harmless name passes.
- Automatic Learning approves new skills automatically in the personal edition, and its recordings cannot be deleted from OpenBot (`docs/automatic-learning.md:62-79`).
- A memory leak across Bots was reported and fixed (#714, closed 2026-10).

## Data residency

- Synthetify OpenBot keeps chats and files on the host; the account service (Cloudflare) holds accounts, billing and signalling (`README.md:510-514`). Hosted servers run in Amsterdam, Germany or the United States.
- CopilotKit OpenBot Desktop keeps workspace data on the laptop; OpenBot Cloud is hosted by CopilotKit.
- Prompts go wherever the model runs. On Azure, a Global Standard deployment may process inference in any Azure region; a Data Zone Standard deployment keeps it in the EU data zone (see [Models and subscriptions](models-and-subscriptions.md)).

## Sources

- Synthetify OpenBot: `SECURITY.md`, `PRIVACY.md`, `docs/provider-terms.md`, code paths as cited, issues and release notes; read 2026-12-09.
- CopilotKit OpenBot: README, `docs/approvals.md`, `docs/TELEMETRY.md`, `docs/configuration.md`, `docs/automatic-learning.md`; read 2026-12-09.
- Reviews: bitdoze.com (2026-11-27, discloses paid invite links), husham.com (Windows), shaggyrs6 on Substack, mausbot.com (a competitor).
