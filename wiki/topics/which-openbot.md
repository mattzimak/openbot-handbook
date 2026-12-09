---
title: OpenBot - which OpenBot
review_by: 2027-06-09
---

# OpenBot - which OpenBot

## Two products with one name

Both products appeared within days of Grok Bot's launch on 11 August 2026 and both are marketed as its open alternative.

- **Synthetify OpenBot** - repository nightly-labs/openbot created 2026-08-12; site openbot.run; X account @OpenBot_; Instagram @openbot.run. Made by Synthetify Labs sp. z o.o. (Trzebunia, Poland), whose name appears as the publisher of the Windows installer.
- **CopilotKit OpenBot** - repository CopilotKit/OpenBot, Show HN on 2026-08-19; site open.bot; X account @0penBot (with a zero); Instagram @openbot.cpk. Made by CopilotKit, the company behind the AG-UI protocol.

The makers dispute the name. In CopilotKit issue #3031 ("OpenBot or ClosedBot?", closed 2026-12-07) a user asked CopilotKit to rename because openbot.run existed first; a CopilotKit maintainer answered that "Open" means any agent, any model subscription and any host rather than open source, and claimed the other project had renamed itself to use CopilotKit's trademark. Neither claim was checked for this wiki.

CopilotKit's own comparison page reports that Google AI Mode mixed the two products up in 7 of 10 answers and ChatGPT in 2 of 10 (vendor figure, https://open.bot/comparisons/which-openbot).

## Other projects called OpenBot

These share the name and have nothing to do with the two products. They are listed so that search results can be sorted.

| Project | What it is |
|---|---|
| ob-f/OpenBot, openbot.org | An older research project that turns a smartphone into a small robot |
| regnull/openbot | A third agent project, Show HN in September 2026 |
| meetopenbot, getopenbot.com | Tagging specialised agents; predates both products |
| OpenBotAuth, OpenBotAvatar, Navin OpenBot | Unrelated tools with the same word in the name |
| OpenMausBot (formerly OpenGrokBot) | A different Grok Bot alternative, often listed beside both OpenBots |

## Side by side

| | Synthetify OpenBot | CopilotKit OpenBot | Grok Bot | OpenMausBot |
|---|---|---|---|---|
| Runs where | The owner's computer (Mac, Windows, Linux), a Linux server, Docker, or a paid hosted server | Desktop with a container engine, a single container, Kubernetes, or OpenBot Cloud | xAI's cloud, United States | The owner's computer |
| How a bot thinks | It is a coding-agent command-line tool: Claude Code, Codex, Grok CLI, Gemini, OpenCode, Hermes, Cursor and about ten more, or a custom OpenAI-compatible endpoint | A built-in LangGraph engine on any model, or any agent the owner brings over AG-UI | xAI's model, chosen by the vendor | Coding-agent command-line tools or any OpenAI-compatible endpoint |
| Uses the owner's existing plans | Yes, through each tool's own login | Yes for ChatGPT and Claude plans, through its own sign-in flow (see [Models and subscriptions](models-and-subscriptions.md)) | Its own plan only | Yes |
| Computer per bot | A folder per agent on one machine; the sandbox is opt-in | A container per person by default, per Bot in Isolated mode | One shared computer per account | One per bot |
| Approvals by default | No: full access and auto-approve | Yes: delete, send, share, post, pay and account changes ask | Per action, with written rules | Per bot |
| Phone and chat apps | iPhone, Android, web; Slack, Discord, Telegram, WhatsApp | Desktop and web live; iPhone, Android, Slack and Teams in early access | Phone and desktop apps | Desktop |
| Licence | PolyForm Noncommercial 1.0.0 (versions to 0.1.11 Apache 2.0) | MIT app; closed server image; Intelligence licence | Commercial service | Apache 2.0 |
| Price for work use | EUR 10 a month per person, EUR 25 for two | Up to USD 29 per active user a month, plus 5 % of model spend above USD 5,000 | USD 30 to 200 a month per account | Free |
| Stars on GitHub, early December 2026 | About 15,400 | About 14,500 (vendor post, 2026-12-02) | - | About 30,000 |
| Release pace | Almost daily (147 releases from 0.1.0 on 2026-08-13 to 0.87.0 on 2026-12-08) | Ten releases from 2026-12-01 to 2026-12-08 | Weekly | Near daily |

Figures for Synthetify and CopilotKit were read from their repositories on 2026-12-09; OpenMausBot's on 2026-12-02 (see the Grok Bot wiki, delivery routes). The open.bot comparison table, the most detailed side-by-side published, is written by one of the two makers and was read as a vendor claim.

## How the two differ in one sentence each

- Synthetify OpenBot is a control room for coding agents the owner already runs: the agent is Claude Code or Codex, and OpenBot adds the team, the schedule, the memory and the phone.
- CopilotKit OpenBot is a governed workspace: the agent runs inside CopilotKit's server, and every action passes a policy gateway that can stop it, ask a person, and write an audit row first.

## Sources

- Synthetify: repository at commit 35b1a4a6 (2026-12-08), README and LICENSE; https://openbot.run/compare/grok-bot (vendor). Read 2026-12-09.
- CopilotKit: repository at commit 77b2659e (2026-12-08, v1.2.13), README; https://open.bot/comparisons/which-openbot and https://open.bot/comparisons/grok-bot (vendor); issue #3031. Read 2026-12-09.
- A Chinese-language post that separates the two by how they connect to agents: https://x.com/meow2149/status/2129961708785693136 (2026-12-07).
