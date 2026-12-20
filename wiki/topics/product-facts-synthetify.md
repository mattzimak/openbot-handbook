---
title: OpenBot - product facts, Synthetify OpenBot
review_by: 2027-03-09
---

# OpenBot - product facts, Synthetify OpenBot

Citations of the form `path:lines` refer to github.com/nightly-labs/openbot at commit 35b1a4a6 (2026-12-08, release 0.87.0). The product changes almost daily, so this page has a short review date.

## What it is

A "local-first desktop workspace for persistent AI teammates" (repository description). It is an Electron, Bun and SolidJS app. The app does not contain a model or an agent of its own: each agent is one of the coding-agent command-line tools installed on the computer, driven by the app. Codex runs as the Codex App Server over standard input and output, Claude runs through the Claude Agent SDK, and the others over their own protocols or ACP (`README.md:596-610`, `docs/ARCHITECTURE.md`).

Supported engines: Codex, Claude Code, Grok CLI, OpenCode, Gemini (Antigravity CLI), Cursor, Cline, Kimi, Devin, GitHub Copilot, Mistral Vibe, Hermes (over ACP), Pi, Inception, DeepSeek, OpenRouter, Muse, any custom ACP agent and any custom OpenAI-compatible endpoint (`docs/architecture/providers.md`). The app installs and updates managed copies of these tools itself; an `OPENBOT_*_PATH` variable points it at the owner's own binary instead (`README.md:179-186`).

"Local-first" is not offline: model calls, web pages and plugins use the network (`README.md:37-40`). Local state is a SQLite event log, `openbot.db` in the app's data folder.

## Agents

- Each agent has a persistent folder `~/OpenBot/Agents/<agent-id>`; all agents share `~/OpenBot/Shared` (`README.md:563-567`).
- An agent has instructions, an avatar, memory, skills, routines and a first-in-first-out queue of work. Agents message each other, send each other files and meet in shared channels (`README.md:22-35`).
- Built-in tools offered to every engine include `ask_user`, `send_message`, `search_memories`, `remember` and `generate_image` (`docs/architecture/providers.md:8-16`).
- A Claude agent on 0.89.0 listed WebSearch among its tools but no direct WebFetch. It reads a page through a web-fetch helper agent or OpenBot's own browser tools (`openbot_browser`), so a job that must read a call page or a document works without an added connector (the agent's own tool list, 2026-12-17).
- Memory is reviewed in the background, and the app suggests skills from past work (`docs/architecture/providers.md:208-365`). An agent can write a skill (`SKILL.md`) into a shared local library (`README.md:389`).
- Context: the app compacts Codex sessions at 80 % of the window; Claude Code compacts itself (`docs/architecture/providers.md:417-433`).
- A "Use my Claude Code setup" switch decides whether Claude agents load the owner's global `CLAUDE.md` and rules; the `env` block of `~/.claude/settings.json` is copied either way (`src/backend/claude-client.ts`).
- Up to 100 accounts per engine can be pooled ("fill first" or "spread"), and up to eight backup models take over when a plan's limit is reached (`docs/architecture/providers.md:1880-2061`).
- First run (version 0.87.0 on macOS, seen first-hand 2026-12-12): after the e-mail sign-in, a screen headed "Build your AI team" says that "OpenBot is free for personal use" and offers "Use free models" or "Use my AI subscription" (ChatGPT, Claude, Grok). Continuing accepts the Terms of Service. The next screen, "Connect your plan", downloads each provider separately. The Claude download is Anthropic's own Claude Code (2.1.341, Mach-O x86_64, signed "Developer ID Application: Anthropic PBC (Q6L2SF6YDW)"). It goes to `~/Library/Application Support/OpenBot/provider-runtimes/claude/<platform>/<version>/bin/claude`, with an `openbot-install.json` that lists a SHA-256 for each file. "Connect Claude" runs `claude auth login --claudeai`, the subscription sign-in rather than an API key, which opens the account's default browser. The sign-in is stored in that macOS user's login keychain as "Claude Code-credentials". The next screen, "OpenBot might control your computer", asks for Screen Recording and Accessibility; it can be passed with "Open OpenBot" without granting either. The main window then shows the plan's weekly usage left (counted together with every other use of the same plan) and 10 free credits. The model picker lists two engines: Claude Code and a bundled OpenCode CLI (2.5.1) for the free models.
- Update to 0.88.0 (macOS, 2026-12-12, installed by hand over 0.87.0): on the next start the app opens a "What's new" dialog that names both versions and the release date, with a note to update a joined server to the same version.
- An agent's instructions are the file `AGENTS.md` in its workspace folder. The agent's page lists them as "Rules this agent always follows". A file written there from outside the app, over SSH, showed up under that heading without any change in the settings screens. On 0.89.0 the change also appears in the agent's chat as "Updated its instructions", with View and Undo (2026-12-17).

## Routines, workflows and scripts

- A routine has one trigger: a schedule or a signed webhook. Its run is a chat or a thread of the agent (`docs/architecture/events.md`, `docs/architecture/agents.md`, `docs/webhooks.md`).
- The workflow canvas is a graph of agents, models, conditions, approvals and triggers; the last 50 versions are kept (`docs/architecture/agents.md:368+`).
- A local scripts API on the loopback interface lets a script message an agent and wait for the answer (`docs/automation.md`).
- Each agent has a **Local scripts** switch (agent settings, 0.89.0, read 2026-12-17). Turned on, scripts on the computer may message that agent, run its routines and accept or decline its approvals. It does not let the agent run scripts, so an agent that only works in chat keeps it off.

## Connected apps (MCP)

Read from the code and documentation at github.com/openbot-hub/openbot commit 056c99f (2026-12-17) and seen in the app (0.89.0 host, 2026-12-17).

- The Marketplace lists apps by category, for example Productivity 86, Documents 12, Design 25, Research 27, Data & Analytics 41 and Automation 19 apps on 2026-12-17. Notion, Linear, GitHub, Supabase, Granola, Gmail, Google Calendar, Google Drive, Atlassian, Figma, Fireflies, Calendly, Stripe, Vercel, Cloudflare and Context7 are there. Strava and Outlook were not; an app outside the list is added with "Add custom" (a URL or a local command).
- Each app is one MCP server row on the host: `stdio` (a local command with its environment) or `http` (an address with fixed headers). A remote app signs in with OAuth in the browser, and OpenBot renews its token before each thread start with no browser (`docs/architecture/integrations.md`, "How an MCP sign-in renews and ends").
- A joined client can connect an app for a host. The sign-in page opens in the client computer's browser, where its user is usually signed in already, and the callback is relayed to the host (the callback relay, `sign-in-relay-v1`). Tested 2026-12-17: apps connected from a MacBook client appeared on a Mac mini host within a minute.
- Several accounts of one app are separate rows; the second gets `#account-<id>` on its address and its own sign-in ("More than one account of one MCP server").
- **An app reaches every agent of the host by default** (`agents: null`), agents with full access included. The Marketplace page of a connected app has an Agents section that limits it to named agents ("Who gets each MCP server"). A change to the list starts a new provider session for each agent concerned.
- **There is no switch per tool.** An app's write tools come with its read tools ("Not covered: Access for each tool"). A "read only" rule for an agent is therefore an instruction, not a control.
- An agent that holds OpenBot's MCP management tools can add a server, and a server added that way keeps `agents: null`, so it reaches every agent.
- Gmail, Google Calendar and Google Drive run through Google's own MCP servers with a monthly meter per app: 5,000 free calls a month, then 1 credit per 50 calls, with a monthly credit limit the owner sets in Server Settings > Google apps (`packages/contracts/src/google-apps-usage.ts`). Google Docs, Sheets and Slides keep a daily limit. Google bills a new tier from 2027-04, so these numbers may change then.
- A host keeps up to 100 MCP servers, disabled ones included.
- **Your own apps connect as custom HTTP rows with a bearer header.** "Add custom" takes an address and headers (`src/main/ipc/mcp-inputs.ts`), so an app you build is connected with `Authorization: Bearer <key>`. Because there is no switch per tool, the key is the control. Give each agent its own key. Put the tool list and the data it may see (for example the companies) in the key's scopes, and let the server deny everything else. Keep drafts behind the app's own review step, and limit the row to the agents that need it. Tested 2026-12-17 with two own apps: one key showed only its three named companies, and a record tagged only with an excluded company answered "not found". The header value is stored in plain text in the host's database (`projection_mcp_servers.headers_json` in `openbot.db`, file mode 600; checked 2026-12-18). Other macOS users cannot read it, but any full-access agent on that host can, so keep each key narrow and easy to replace: read only unless a write is the job.
- **A second door to a system needs a rule change in the same step.** An agent whose rule files name one tool for a system refuses a newly connected app for that system, and it does not take a message typed in the host's own window as the owner's word: that window is a member of its own. Tested 2026-12-18: the agent saw the new tools, called none and asked the owner. That is the guard working, so do not answer for the owner. Change the rule files, make the new app read only in its key, keep every change on the first door, then ask for one read from a new thread and compare it with the app's own log.

## Browser and computer use

- An embedded browser, a Chrome extension and a side panel (`docs/architecture/browser.md`).
- Computer use through the separate MIT-licensed binary `cua-driver`, offered to every engine on macOS, Windows and Linux (`docs/architecture/computer-use.md`).
- A Vault holds logins and cards; agents see only the last four digits of a card (https://openbot.run/compare/grok-bot; goremy.ai review).

## Surfaces

- Desktop: macOS 13 or later, Windows 10 or later (x64), Linux AppImage (x64, arm64); Ubuntu 23.10 and later need an AppArmor profile (`README.md:44-75`).
- macOS builds ship for both Apple silicon (`-arm64.dmg`) and Intel (`-x64.dmg`); the optional Host package is Apple silicon only in 0.87.0 (`OpenBot-Host-0.87.0-arm64.pkg`). Each release carries `SHA256SUMS-*.txt` and a Sigstore bundle per platform (`*-macos-x64.sigstore.json` and others) holding SLSA provenance from `.github/workflows/release.yml` at the release tag; `gh attestation verify <file> -R nightly-labs/openbot --bundle <bundle>` checks it (release assets of v0.87.0, verified 2026-12-09).
- The Mac app is signed **"Developer ID Application: Akudama GmbH (ZTRDTUL87R)"** and notarized, not under the Synthetify Labs name used on Windows and in the app stores. The repo pins that Apple team (`docs/RELEASING.md:43`, `scripts/host-installation.ts:4`), so this name is the expected one. How Akudama GmbH relates to Synthetify Labs is not stated in the repo [VERIFY].
- iPhone app (with CarPlay and an Apple Watch relay) and Android app, paired by QR code; a browser client at openbot.run/app (`README.md:403`, `README.md:493-498`).
- Chat apps: Slack, Discord, Telegram and WhatsApp. WhatsApp moved to the official WhatsApp agent in 0.86.1; the earlier linked-device mode is legacy (`docs/messaging.md`; release notes).
- Mail: a generic IMAP and SMTP client (`docs/architecture/email.md`). A terminal pane since 0.82.0.

## Servers and hosting

- Linux server: an install script, then `sudo openbot login`; used from the desktop app, the phone or the browser client (`README.md:129-140`, `docs/self-hosted-server.md`).
- Docker image `ghcr.io/nightly-labs/openbot:latest` with a seccomp profile; guides for AWS ECS (EC2) and Umbrel (`docs/docker.md`, `docs/aws-ecs.md`, `docs/umbrel.md`).
- Hosted servers sold by the vendor run in a boat.dev sandbox or a rented VPS (Leaseweb Amsterdam or United States, Contabo Germany) (`docs/hosted-servers.md`; https://openbot.run/compare/grok-bot).
- Accounts are optional and use one-time e-mail codes. The account service runs on Cloudflare Workers and D1 and holds accounts, billing and signalling, not chats or files. Hosts are reached peer to peer over WebRTC, and the account service, signalling and TURN can be self-hosted (`README.md:510-514`, `README.md:616`, `docs/self-hosting.md`).
- A shared Mac can host several tenants, one standard macOS user and one app instance each (`docs/multi-tenant-hosting.md`).
- A desktop host is reached from other devices by publishing it to its account. Its Team API stays on loopback; a hidden, sandboxed page connects invited desktop and phone clients over WebRTC, directly or through the vendor's TURN server, and after two seconds without data channels through an end-to-end encrypted WebSocket relay. Private network mode turns both relays off. The vendor's Cloudflare service stores accounts, memberships and invitations, not chats, files, commands or remote desktop media (`README.md:567-572`, `README.md:755-757`, read 2026-12-15). So a Mac that runs the agents can be driven from the desktop app on another Mac signed in to the same account, or invited to it. [VERIFY in the app: the client Mac's own local host stays empty if it runs no agents]
- Members per host: the hosted plans allow Starter 1, Standard 5 and Pro 10 active members, owner included; a host without a plan takes its owner's licence (Starter 1, Team 2 to 25), and a host with neither has 3. A full host refuses a join (`docs/hosted-servers.md:338-347`, read 2026-12-15).
- One account, several servers: the phone signs in to an account and "then shows all servers of the account"; a server the desktop app already joined is in the phone's list (`docs/self-hosted-server.md:310-316`, read 2026-12-15). Because a host without its own plan takes its owner's licence, one licence covers every host one account owns. Seen in 0.88.0 on 2026-12-15: a second desktop instance on the same Mac, under another macOS user and signed in to the same account, offers "Open <server>" (join the existing server as a window) or "Start new on this computer" ("Make a new team here. Your servers keep their agents and chats."). Start new creates a second server, first named "Local"; the server menu then lists both. The name is set in Server settings > General > Server name (saved with Enter). Seen in 0.89.0 on 2026-12-17: Tab out of the field does not save; the page shows "Changes not saved" until **Save** is clicked. Only the server owner can change the name ("Only the server owner can change this name."), and only while the server is online: on an offline server the other device shows "Server settings unavailable - The host is offline".
- Publishing is per server. Seen in 0.89.0 on 2026-12-17: a second server made with "Start new on this computer" ran on its Mac but was unreachable from the owner's other Mac, which showed "<server> is offline. Make sure that its computer is on, OpenBot is open, and Publish this server is on in Server settings > Members. Code: signal/host_unavailable". On the host, Server settings > Members > **Publish this server** was off ("Not reachable online"). Switched on, it read "Reachable online. Only invited people can sign in", the host logged `host:start`, and the other Mac's app connected 60 seconds later, in line with the desktop asking Signal about an unavailable host at most once a minute (`docs/hosted-servers.md:228-229`). The same Mac had also been offline for a day and a half before that, because its macOS user was not signed in after a restart (see the Mac host note below). [VERIFY: whether the switch was off from the first start or went off when the app quit uncleanly]
- Several Claude accounts per server: Server settings > Providers > Claude lists "Accounts", "1 of 100. Each agent uses one account.", with **Add account** (a second `claude auth login --claudeai` in the browser) and, in its menu, "Add account with API key". With two or more accounts a **Pool accounts** switch appears: "Agents use one account until it nears a usage limit, then the account whose limit resets first." The first-run "Connect your plan" screen shows only one account (seen in 0.88.0 on 2026-12-15). Where they live (seen 2026-12-15): the first account uses the macOS user's normal `~/.claude.json`; each further account gets its own Claude Code config folder under `~/Library/Application Support/OpenBot/provider-accounts/<id>/` and its own login-keychain item (`Claude Code-credentials-<hash>`). Each account row shows its own usage ("0% left · Weekly", with the reset time on hover), and the agents using it ("Used by Lead"). Adding an account runs `claude auth login` in the default browser, so a browser still signed in to claude.ai re-authorises that same account and OpenBot answers "This Claude account is already connected"; sign the browser out of claude.ai first. The sign-in page opens on the host, not on the device that clicked Add account, and OpenBot does not show or log the link (seen 2026-12-17, 0.89.0), so a remote owner finishes it over screen sharing; a locked host session has to be unlocked first. A new account row shows no usage until its first turn.
- The self-hosted server is the Linux build only (Ubuntu 24.04 or 26.04, x86_64 or arm64, systemd); a client older than the server cannot connect until it updates (`docs/self-hosted-server.md:1-12`, `:190`).
- On macOS the app runs inside a signed-in user session: per-user LaunchAgents start it in each tenant's existing Aqua session after an update (`docs/multi-tenant-hosting.md`). The optional Host package (`openbot-host setup`, `verify`, `status`) and its update helper fetch Apple Silicon releases only (`OpenBot-Host-<VERSION>-arm64.pkg`, `README.md:755-760`); an Intel Mac runs the x64 desktop build, one instance per signed-in user, updated by hand.
- Remote updates on a macOS host (0.89.0 to 0.90.0, tested 2026-12-17): with Settings > Updates > "Allow updates from server members" on, a server member presses Update in their own client and the host downloads, installs and restarts itself. In the test, the host was back on the new version about 30 seconds later, with agents, providers, saved keys and Claude accounts intact. The install runs only when the host's macOS user can write both the app bundle and its parent folder (`assertUnattendedInstall` in `src/main/update-service.ts`); otherwise it stops with an error that asks for an administrator password. An app in `/Applications` installed by an admin therefore never updates remotely. The fix is a copy in the host user's `~/Applications`, made with `ditto`, plus a login item or LaunchAgent that opens that copy. Several hosts on one Mac then each update on their own schedule, and the shared `/Applications` copy serves as the rollback. A second host on the same Mac went from 0.89.0 to 0.92.0 this way on 2026-12-19 (download to installed in 25 seconds): its agents, routines, per-agent app limits and `AGENTS.md` files came through unchanged, the three built-in skills were written back into every agent folder as on every start, and the built-in Workflow builder agent came back on a newer default model. Check the built-in agents after an update, not only your own.

## Teams

- Team members join a host over WebRTC (Team API protocol v9) and see a live copy of its agents (`docs/architecture/team-api.md`, `docs/architecture/sync.md`).
- Several releases require every joined server to run the same version (release notes of 0.84.0 and others).
- The source repository moved from the `nightly-labs` organization to `openbot-hub/openbot` by 0.90.0 (2026-12-15): the GitHub API answers the old path with a 301 to the same repository id, created 2026-08-12, so it is a transfer, not a new repository; the 0.90.0 release notes link to the new path. The desktop app's update feed (`app-update.yml`, 0.89.0) still names `nightly-labs/openbot`, which keeps working through the redirect (checked 2026-12-17). Release assets for 0.90.0 still include the x64 DMG with its sigstore bundle and SPDX file. A download script or pin that hardcodes the old path should follow redirects or switch to the new one.
- Turns that team members send to Claude agents on the host run on the host owner's Claude sign-in (`docs/provider-terms.md:29`).

## Imports

- From Grok Bot: an export agent inside Grok Bot packs name, instructions, avatar, skills, routines and memories into a zip that OpenBot imports; workspace files go to an `imported/` folder; chat history is not carried (`README.md:395-399`).
- From Hermes: an import guide (https://openbot.run/guides, 2026-10-27).

## Licence

- PolyForm Noncommercial 1.0.0, "Copyright 2026 Synthetify Labs" (`LICENSE`). It is source-available, not open source. Versions up to and including 0.1.11 remain Apache 2.0 (`README.md:740-747`).
- Free for noncommercial use: personal, hobby, study, research, charity, school and government (https://openbot.run/guides/is-openbot-open-source).
- Commercial use "includes use by employees for work, internal business operations, work for clients, and hosting for third parties" (Commercial License Agreement 1.4, https://openbot.run/commercial-license, updated 2026-10-29). Commercial use was free until 2026-12-01. The maintainer's welcome post on Reddit states the same split: free for noncommercial use, a licence for commercial use ([r/OpenBot_ 1xnpqof](https://www.reddit.com/r/OpenBot_/comments/1xnpqof/)).
- A seat is one person; AI agents are not seats (1.6). A hosted server does not include a licence (2.9). Hosting for third parties is allowed if every person who signs in has a seat (5.1); embedding OpenBot in a product for others needs written consent (5.2); no competing product (5.5). If the licence server is unreachable, there is a 24-hour grace period, then new sign-ins stop (3.3). Polish law applies.
- What users say about it on Reddit: enforcement was described on the project's Discord as an "honor system" ([r/OpenBot_ 1ydlxj2](https://www.reddit.com/r/OpenBot_/comments/1ydlxj2/)) [VERIFY]; one user claims the fine print requires the vendor's hosted server for commercial use ([r/OpenBot_ 1yf9qvw](https://www.reddit.com/r/OpenBot_/comments/1yf9qvw/)), which the agreement read for this wiki does not say (a hosted server does not include a licence, 2.9, and self-hosting for others is allowed with a seat per person, 5.1); another claims models refuse work tasks without a licence (1ydlxj2) [VERIFY: unconfirmed]. The licence moved at least one user to MausBot, which is Apache 2.0 ([r/SelfHostedAI 1xgstht](https://www.reddit.com/r/SelfHostedAI/comments/1xgstht/)), and another calls "Open" in the name of a product that is not open source a red flag ([r/hermesagent 1y64c9n](https://www.reddit.com/r/hermesagent/comments/1y64c9n/)).

## Prices

| Item | Monthly | Yearly (per month) | Notes |
|---|---|---|---|
| Personal and noncommercial | Free | Free | Every feature |
| Starter licence | EUR 10 | EUR 8 (EUR 96 a year); EUR 7.20 with a hosted server | 1 person, 50 credits a month |
| Team licence | EUR 25 for 2 people, EUR 15 each extra | EUR 20, EUR 12 each extra; EUR 18 and EUR 10.80 with a hosted server | 2 to 25 people, 150 credits a month; more than 25 is Enterprise |
| Hosted server Starter | EUR 30 | EUR 24 | 25 GB, 1 member |
| Hosted server Standard | EUR 50 | EUR 40 | 75 GB, up to 5 members |
| Hosted server Pro | EUR 100 | EUR 80 | 150 GB, up to 10 members |

Sources: https://openbot.run/pricing (read 2026-12-09), `packages/contracts/src/license.ts`, `packages/contracts/src/billing.ts`. Prices are also shown in USD, PLN and BRL. Credits pay for image and video generation inside the app; the vendor does not resell model usage, which runs on each tool's own login or key (`docs/provider-terms.md`).

## Releases and the issue tracker

- Releases ship almost daily: 147 from 0.1.0 (2026-08-13) to 0.87.0 (2026-12-08) (`CHANGELOG.md`). Release notes never use the word "breaking"; practical breaks are joined servers that must run the same version and the licence change after 0.1.11.
- About 9,400 open issues on 2026-12-08 (GitHub API). Most are filed by the app's own reporter through the `openbotgit[bot]` GitHub App, labelled `from-app`, `agent-reported` and `needs-triage`; a duplicate report is added as a comment (`packages/contracts/src/feedback.ts`). Comment counts therefore measure how many users hit a problem, not discussion.
- The maintainers prefer issues to pull requests; a feature needs the `approved` label before a pull request (`CONTRIBUTING.md:12-47`; discussion #1393).
- On Reddit the maintainer (u/Open_bot) answers in r/OpenBot_ quickly and concretely: multi-device access over Tailscale and the token cost of several agents ([1xnpqof](https://www.reddit.com/r/OpenBot_/comments/1xnpqof/)), the one-server limit with a workaround ([1xsxcbm](https://www.reddit.com/r/OpenBot_/comments/1xsxcbm/)), which OpenBot the subreddit is about ([1y6h1l3](https://www.reddit.com/r/OpenBot_/comments/1y6h1l3/)), provider setup ([1y80nsq](https://www.reddit.com/r/OpenBot_/comments/1y80nsq/)), subscription terms ([1y86s3n](https://www.reddit.com/r/OpenBot_/comments/1y86s3n/)), per-person containers ([1yb6002](https://www.reddit.com/r/OpenBot_/comments/1yb6002/)) and the Antigravity ban ([1ybvsp6](https://www.reddit.com/r/OpenBot_/comments/1ybvsp6/)). Switchers describe the developer as unusually active ([r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/)). Threads without a visible maintainer reply in the comments read: promotional posts by suspected bot accounts in the subreddit ([1y5qky9](https://www.reddit.com/r/OpenBot_/comments/1y5qky9/)), paid image credits overriding the model's own images ([1y8t8j7](https://www.reddit.com/r/OpenBot_/comments/1y8t8j7/)) and the Windows installer quarantined by antivirus ([1xtkld3](https://www.reddit.com/r/OpenBot_/comments/1xtkld3/)).

## Known limits

| Limit | Source |
|---|---|
| Agents run with full access and auto-approve unless changed per agent | `packages/contracts/src/ipc-agents.ts:38`, `ipc-approvals.ts:78-81` |
| Computer Use is on for every new agent | `src/backend/agent-store.ts:1654` |
| The Usage page shows what the work would cost at API prices, not what was paid; on plans the real cost is the plan | Oliur Online and Agent Mode Hq videos; one reviewer misread it as spend (Serop) |
| The one-time server install command works once and expires after 15 minutes | Metics Media video, 2026-12-06 |
| Voice is set for the whole app, not per agent, and is hold-to-talk with text replies; reviewers call it weaker than Grok Bot's voice calls | TradersPost and John Aspinall videos |
| Automations can fail without a reason, and clicking a trace item did nothing (early December) | Serop video, 2026-12-06 |
| Mentions and agent-to-agent messages work only within one server | Maintainer on r/OpenBot_ (1xsxcbm), 2026-11-10; r/OpenBot_ 1y4vp6h |
| Bots are not queued for the computer or the browser, so two agents doing browser work at once collide | r/OpenBot_ 1xutdo5 (user) |
| The Mac app timed out adding a remote VPS on 0.81.3 (fixed later) | r/OpenBot_ 1yacik9 (user) |
| The Windows app could not reach the account service ("Service unavailable") | r/AI_Agents 1x5qm9i (user, October 2026) |
| Composio and Zapier MCP servers failed with the Antigravity (Gemini) provider | r/OpenBot_ 1y2hcwc (user) |
| The app keeps suggesting a paid hosted server, with no switch to mute it | r/SelfHosting 1xpwnes, r/OpenBot_ 1y8ijrl (users) |
| More than 200 tools load per agent by default; some cannot be switched off without patching; MCP tools reach other agents | r/GrokBot 1ydrczi, r/OpenBot_ 1ydwyka (users) |
| Gemini account pooling is off, so a Gemini agent stays on its selected account when the limit is reached | Maintainer on r/OpenBot_ (1ybvsp6), 2026-12-03 |
| Several users of one host share agents and chats; separate people need separate accounts and containers | r/GrokBot 1y514vi; maintainer on r/OpenBot_ (1yb6002) |
| Provider runtimes fill a server's disk | r/OpenBot_ 1xy7fd8 |
| The "Workspace only" sandbox cannot run in Docker or on some Ubuntu setups | `docs/docker.md:572-578`; issue #9746 |
| The computer must stay awake, or the work moves to a server | `README.md`; reviews (bitdoze, husham) |
| Memory and CPU grow with the size of the team (Electron) | bitdoze review; release notes 0.74 to 0.80 |
| Routine scheduler can stop firing for all routines (open) | issue #15907 |
| Routine runs end while a subagent runs and the work is lost (open) | issue #20303 |
| Local database recreated empty after quit, all agents and chats lost (closed) | issue #19476 |
| WhatsApp own chat stops reaching the agent after a restart (open) | issue #13160 |
| The Windows app is less fluid than the Mac app (open) | issue #5221 |
| Permission prompts did not persist and there was no fallback across several ChatGPT accounts (two of three fixed the next day) | discussion #3294 |
