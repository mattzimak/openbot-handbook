---
title: OpenBot - security and governance
review_by: 2027-03-09
---

# OpenBot - security and governance

OpenBot gives agents the computer and asks for nothing unless told to: full access, auto-approve and Computer Use are the defaults, and every limit is something the owner sets. Paths refer to the commit named on the [product facts](product-facts-synthetify.md) page.

## Access levels

| Level | What the agent can do | Notes |
|---|---|---|
| Full access (default) | Everything the user account can do, with `approvalPolicy: never` | `DEFAULT_AGENT_ACCESS = "full"` and `defaultAutoApprove: true` (`packages/contracts/src/ipc-agents.ts:38`, `ipc-approvals.ts:78-81`); "Full local access is not a security boundary" (`README.md:710-718`) |
| Ask first | Asks before commands (Codex `untrusted`) | Set per agent |
| Workspace only | Writes only in the agent's folder, the shared folder and up to 32 added folders; bubblewrap on Linux, the Claude sandbox on macOS | Does not run in Docker or on some Ubuntu setups (`docs/docker.md:572-578`, issue #9746); refused since 0.63.0 where the host cannot enforce it (shaggyrs6 review) |

Only the user can widen an agent's access (`docs/architecture/agents.md:1420-1424`). Computer Use controls the whole desktop through `cua-driver`, and it is **on for every new agent**: `computerUse: true` in the agent record (`src/backend/agent-store.ts:1654`), and an agent without the field counts as enabled (`packages/contracts/src/ipc-agents.ts:44-46`). A tester on 0.52.1 saw no first-launch consent screen, although the README describes one (Agent Mode Hq video, 2026-10-29).

First-hand on version 0.87.0 with a Claude Code agent (macOS, 2026-12-12):

- A new agent started at Full access with Computer Use on. The agent's access menu offered only "Workspace only" and "Full access"; there was no "Ask first" for this engine.
- The app describes Workspace only like this: writes are limited to the agent's workspace, the shared folder and the temporary folders; reads and network stay available; "A file edit outside asks you first. A command cannot write outside." Computer Use and the OpenBot browser are not limited by it, so Computer Use is switched off separately.
- Tested on the agent: a file-tool write to the user's Desktop stopped at an approval card ("Change files ... outside the agent's workspace") and was denied; a shell `touch` in the user's Documents failed with "Operation not permitted" from the sandbox; a write inside the workspace went through without a prompt. Neither outside file existed afterwards. For a Claude agent, Workspace only therefore gives a sandbox for commands and an approval for outside edits, but no approval before each command.

Version 0.88.0, same host, after a manual update (2026-12-12):

- A Claude agent's access menu still offers only "Workspace only" and "Full access".
- An agent on the OpenCode engine offers all three: Workspace only, Ask first and Full access. Its Workspace only works differently, in the app's words: "The whole OpenCode process runs in a sandbox, so a write outside fails". The app marks it macOS only. Computer Use and the OpenBot browser are again outside the limit.
- A new agent again started at Full access, with Computer Use on and Folders set to all files, so all three are changed before the agent's first task.

"Ask first" has not always meant ask first. The release notes record four gaps, each closed since:

| Release | Gap that was closed |
|---|---|
| 0.68.0 (2026-11-11) | An Ask first agent that created a new agent gave it Full access |
| 0.77.0 (2026-11-23) | A Codex agent on Ask first ran commands outside its workspace, `sudo` included, without an approval card |
| 0.79.0 (2026-11-25) | An OpenCode agent on Ask first ran commands and changed files without asking |
| 0.82.0 (2026-12-02) | With Skill learning on Ask first or Off, an agent could still save and install a skill on its own |

An engine added later may repeat the pattern, so an access level is checked by a test on the agent itself before it is trusted (see [Best practices](best-practices.md)).

Users react to the defaults in two ways. One uninstalled the app after an agent said it had full read and write access to the system; the replies named the remedies: limit the agent to its workspace, switch Computer Use off, rely on it asking before hard-to-undo actions, or run it in a container or virtual machine ([r/OpenBot_ 1y9e1it](https://www.reddit.com/r/OpenBot_/comments/1y9e1it/)). Another ran Codex and Claude Code at full access on an isolated Windows remote-desktop machine and calls the missing per-action approval "a product decision, not a security boundary" ([r/SelfHostedAI 1xgstht](https://www.reddit.com/r/SelfHostedAI/comments/1xgstht/)). A user sandboxing two coding agents reports that OpenBot ignores Claude Code's own sandbox settings, so the sandbox is set in OpenBot, and isolation for work that needs Docker comes from a virtual machine per project ([r/OpenBot_ 1ydwyka](https://www.reddit.com/r/OpenBot_/comments/1ydwyka/)) [VERIFY: single user, not checked in the code].

A test on 0.89.0 (2026-12-17, two Claude agents on a Mac host) points the same way for permission rules. A `permissions.deny` list in the agent folder's `.claude/settings.json` did not stop the denied tool: OpenBot's own MCP tool `mcp__openbot__list_agents` still ran after three tries, also in a fresh process with the folder trusted. The tester saw OpenBot start Claude Code with `--setting-sources=project,local` and its own `--settings`. Claude Code's documentation says that this source list does load a project's `.claude/settings.json` and that permission lists from `--settings` merge with the file's ([CLI reference](https://code.claude.com/docs/en/cli-reference), [settings](https://code.claude.com/docs/en/settings.md#lists-merge-instead-of-overriding), read 2026-12-17). So the cause is somewhere in how OpenBot starts the agent [VERIFY: the working directory Claude Code treats as the project, or the way OpenBot serves its own tools]. In practice, an agent's tools are narrowed with the app's controls: Workspace only, Computer Use off, and skills removed. A deny list in the agent folder is not a control to rely on.

## Credentials

- The app uses each tool's own login and states that it does not copy provider credentials; `XAI_API_KEY` and per-session MCP tokens are never persisted or logged (`README.md:297-299`).
- To show whether Claude is signed in, it reads the macOS keychain item "Claude Code-credentials" (or the Windows Credential Manager) in memory (`src/backend/claude-stored-sign-in.ts`). Its terms page says the opposite: "OpenBot does not read, copy or store them" (`docs/provider-terms.md:15-31`).
- Environment values for engines and custom agents are encrypted with Electron safeStorage (`docs/architecture/providers.md:1752-1878`). Agent commands can still read the engine's environment; only Codex filters variable names containing KEY, SECRET or TOKEN.
- Turns that team members send to Claude agents on a host run on the host owner's Claude login (`docs/provider-terms.md:29`). The vendor rates that "High" risk against Anthropic's terms.
- Any model proxy on the loopback interface without its own authentication is reachable by every agent that has a shell, and so is any key it adds.

## GitHub and repositories

- **The built-in connector** (Marketplace > Apps > GitHub, 0.89.0) installs the GitHub App "OpenBotGit". It asks for contents, pull requests, issues, workflows and administration write, plus read on actions, checks, metadata and statuses. One connection serves the whole host: every agent there gets git credentials through a credential helper, `GH_CONFIG_DIR` and the GitHub MCP proxy. Installation tokens are minted by OpenBot's server (`src/main/github-connector-*.ts`, read 2026-12-17).
- **Administration write can undo a protected branch.** Updating a ruleset needs that permission, and a ruleset's bypass list can name a GitHub App (GitHub REST and rulesets docs). Use the connector for code repositories where agents are meant to open PRs, with the App's permissions and repositories narrowed; not for repositories agents should only read.
- **Read-only knowledge repositories** (company notes, a personal brain): one GitHub App you own with contents: read, installed per owner on the chosen repositories. Its private key stays in a separate admin macOS user, which mints a 1-hour token per pull and leaves a read-only copy for the agent user. Workspace only limits writes, not reads, so a key in the agent user's home is readable by every agent there. Deploy keys work as a stopgap: one per repository, no expiry, no PRs. GitHub points long-lived integrations away from personal access tokens.
- **Agent writes:** the agent writes to its own desk repository. The admin user copies the desk's files without `.git` into its own clone and pushes; it never runs git inside the agent's clone, whose hooks and config the agent controls. A person promotes anything that goes into the trusted notes.
- **Costs and limits:** protected branches and rulesets on private repositories need GitHub Pro or Team. A key kept out of the agent's user protects the key, not the data: an agent that reads private notes, reads web pages and has network access can still send the notes out.

## Remote setup over the debugging port

- In first-hand use (version 0.87.0, Electron 45.3.4, macOS 15, checked 2026-12-10) the desktop app started with Electron's `--remote-debugging-port=<port>` accepted the Chrome DevTools protocol on `127.0.0.1`. An administrator working over SSH can then read and click through the first-run screens of another macOS user's OpenBot through an SSH tunnel, without Screen Sharing.
- The DevTools endpoint has no authentication. Loopback is shared by every user on the machine, so while the port is open any local process, including other agents on the same host, can drive the app and everything it is signed in to. The flag is used only during a supervised setup. Before the app is left unattended, it is quit and opened again without the flag, and a request to `http://127.0.0.1:<port>/json/version` must get no answer.
- Sign-in codes and provider sign-ins stay with the account holder even when the window can be driven remotely.

## Data paths reported by users

- The Android app reached the host through the vendor's servers, not directly ([r/OpenBot_ 1xqndx1](https://www.reddit.com/r/OpenBot_/comments/1xqndx1/)); this fits a TURN relay, which is used when a direct WebRTC connection fails and can be self-hosted (`docs/self-hosting.md`).
- An agent published a page to the vendor's hosted pages instead of writing a local file, and paid image credits replaced the model's own image generation, with the switch turned back on after updates ([r/OpenBot_ 1y8t8j7](https://www.reddit.com/r/OpenBot_/comments/1y8t8j7/), one report, no maintainer reply).
- Defender and McAfee deleted the Windows installer ([r/OpenBot_ 1xtkld3](https://www.reddit.com/r/OpenBot_/comments/1xtkld3/)).
- A Hermes user names as a concern that messages sit on the vendor's servers ([r/hermesagent 1y64c9n](https://www.reddit.com/r/hermesagent/comments/1y64c9n/)). The documentation says the account service holds accounts, billing and signalling, not chats (`README.md:510-514`); the claim is unconfirmed either way [VERIFY].
- The image-credit and installer reports had no maintainer reply in the comments read.

## Telemetry

- Product analytics go to the vendor's self-hosted OpenPanel without chat content (`PRIVACY.md:265-300`).
- "When analytics is off or not answered, the desktop app, the local host, the browser app and the mobile app still send basic product events and error reports", with an anonymous install id (`PRIVACY.md:504-516`). Billing events from the account service cannot be stopped from the app.
- On the first-run screen of version 0.87.0 the analytics box "Help make OpenBot better" ("Share usage with your account. Never chats or files.") was unticked by default (seen first-hand 2026-12-12). Leaving it unticked still leaves the basic events above.

## Reliability reports that bear on data

| Report | State on 2026-12-09 |
|---|---|
| #19476 Local database recreated empty after quit; all agents, chats and routines lost | Closed |
| #20303 Routine runs end while a subagent runs and "the work is silently lost" | Open |
| #15907 Routine scheduler stops firing entirely; a restart does not help | Open, 27 reports |
| #6167 Agents disappeared from the list; their channel lost all members | Open |
| #15780 WhatsApp group stops receiving messages and files | Open, 33 reports |

The local state is `openbot.db` and the `~/OpenBot` folder; a copy of both is the only restore path.

## Windows

- Windows Security blocked unsigned helper binaries (`pi.exe`, `sherpa-onnx.node`, issues #12235, #25268, closed); Kaspersky flagged PowerShell temp scripts as a Trojan (#26105, open).
- Independent guides advise a separate Windows user or a spare PC, because sandboxing is weaker there, and checking the installer's publisher, "SYNTHETIFY LABS" (husham.com guide; @rctechmotion). On macOS the expected signer is a different name, "Akudama GmbH" (Apple team ZTRDTUL87R), which the repo pins ([Product facts](product-facts-synthetify.md)).

## Recent security fixes

Vault values hidden in replies (0.86.0); 180-day session expiry and patched `cross-spawn` and `ws` advisories (0.82.0); MCP server values hidden from team members and member permission checks (0.81.2) (release notes).

## Data residency

- OpenBot keeps chats and files on the host; the account service (Cloudflare) holds accounts, billing and signalling (`README.md:510-514`). Hosted servers run in Amsterdam, Germany or the United States.
- Prompts go wherever the model runs. On Azure, a Global Standard deployment may process inference in any Azure region; a Data Zone Standard deployment keeps it in the EU data zone (see [Models and subscriptions](models-and-subscriptions.md)).

## Sources

- OpenBot: `SECURITY.md`, `PRIVACY.md`, `docs/provider-terms.md`, code paths as cited, issues and release notes; read 2026-12-09 (GitHub connector code 2026-12-17).
- GitHub docs on deploy keys, GitHub App installation tokens, personal access tokens, rulesets and plans; read 2026-12-17.
- Reviews: bitdoze.com (2026-11-27, discloses paid invite links), husham.com (Windows), shaggyrs6 on Substack.
- Reddit threads linked inline; the full list is on [Sources](../sources.md).
