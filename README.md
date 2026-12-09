# OpenBot handbook

[![License](https://img.shields.io/github/license/mattzimak/openbot-handbook)](https://github.com/mattzimak/openbot-handbook/blob/main/LICENSE) ![Last commit](https://img.shields.io/github/last-commit/mattzimak/openbot-handbook?label=updated) ![15 entries](https://img.shields.io/badge/15%20entries-2ea043) ![0 dead links](https://img.shields.io/badge/0%20dead%20links-2ea043) ![Unofficial](https://img.shields.io/badge/Unofficial-lightgrey)

15 entries · last verified 2026-12-09 · 15 links checked · 0 dead

One founder's handbook for Synthetify OpenBot (openbot.run), a desktop app that runs the coding-agent tools you already have (Claude Code, Codex, Grok CLI and others) as a team of persistent agents on your own machine or server: a self-hosted alternative to Grok Bot. Other projects share the name; this handbook covers openbot.run only. This page holds the best practices by topic, the [wiki](wiki/README.md) with the evidence behind each one, and the videos worth your time.

The practices were judged against the codebase and its release notes (0.87.0), a live Azure OpenAI test, 13 videos checked against their captions, 57 Reddit threads, Instagram and X posts and independent reviews, all read on 8 and 9 December 2026. Where the evidence is a single report, the wiki marks it unverified. Suggest a link or a correction by opening an issue (see [CONTRIBUTING.md](CONTRIBUTING.md)).

This handbook is unofficial and not affiliated with Synthetify Labs. Sibling handbooks: [Grok Bot handbook](https://github.com/mattzimak/grokbot-handbook), [Claude Code handbook](https://github.com/mattzimak/claude-code-handbook).

## Contents

- [Best practices by topic](#best-practices-by-topic)
- [Learn](#learn)
- [Official sources](#official-sources)
- [Wiki](#wiki)
- [How this list is built](#how-this-list-is-built)
- [License](#license)

## Best practices by topic

The short version. Each line links to the wiki section with the sources; the numbered rules live in [Best practices](wiki/topics/best-practices.md).

### Which OpenBot

- Several unrelated projects are called OpenBot, and search engines, assistants and Reddit users mix them up. This handbook covers openbot.run (github.com/nightly-labs/openbot, PolyForm Noncommercial), a desktop app driving your own coding agents. ([Which OpenBot](wiki/topics/which-openbot.md))
- It fits one person who already pays for coding-agent plans or holds model keys and can keep a computer on. ([Wiki home](wiki/README.md))

### Installing

- Name the product before installing anything: download only from openbot.run or the GitHub Releases page, and use a guide only when it names this product. ([Rule 1](wiki/topics/best-practices.md#installing))
- Check the download: checksum and build attestation on Linux, publisher and SHA-256 on Windows. Never start the app with `--no-sandbox`. ([Rule 2](wiki/topics/best-practices.md#installing))
- Settle the licence before the first work task. Personal use is free; any work use, client work included, needs a seat since 1 December 2026, and agents are not seats. ([Licence](wiki/topics/product-facts-synthetify.md#licence))

### Where it runs

- Never under the account you work in. "Workspace only" limits where an agent writes, not what it reads, so the app runs under a separate user, on a spare machine or on a server. ([Rule 4](wiki/topics/best-practices.md#where-it-runs), [Security and governance](wiki/topics/security-and-governance.md#access-levels))
- Routines need a host that stays on: a Mac mini, a VPS, a hosted server or a cloud free tier. On a Mac the app lives in a signed-in user session, and the multi-tenant Host package is for Apple Silicon only. ([Rule 5](wiki/topics/best-practices.md#where-it-runs), [Servers and hosting](wiki/topics/product-facts-synthetify.md#servers-and-hosting))
- One host per business or client, and pinned versions on any host that runs real work: releases ship near daily. ([Rules 6-7](wiki/topics/best-practices.md#where-it-runs))

### Access and approvals

- A new agent starts at Full access with auto-approve and Computer Use on, and loads more than 200 tools. Set its access and trim its tools before its first task. ([Rule 8](wiki/topics/best-practices.md#access-and-approvals))
- Test an access level on the agent itself. "Ask first" did not ask for Codex and OpenCode agents until late November 2026. ([Rule 9](wiki/topics/best-practices.md#access-and-approvals), [Access levels](wiki/topics/security-and-governance.md#access-levels))
- Sending, publishing, paying and personal data wait for a person: read and draft rights first, send rights later or never. Skill learning stays on Ask first. ([Rules 10-11](wiki/topics/best-practices.md#access-and-approvals))
- Hard limits live in what the host lacks (no production keys, branch-only repository keys), not in instructions. The vendor's hosted pages and paid Credits are outbound paths too. ([Rule 12](wiki/topics/best-practices.md#access-and-approvals), [Data paths](wiki/topics/security-and-governance.md#data-paths-reported-by-users))

### Models and accounts

- A plan login only for agents its owner alone uses. Agents that serve other people or run unattended go on an API key or a cloud endpoint. Never paste a Claude `setup-token` into a third-party app. ([Rule 13](wiki/topics/best-practices.md#models-and-accounts), [Choosing a route](wiki/topics/models-and-subscriptions.md#choosing-a-route-per-bot))
- Codex is a harness, not a route: Codex on an API or Azure key may run unattended; Codex on a ChatGPT login may not run as a hosted or commercial service. ([Choosing a route](wiki/topics/models-and-subscriptions.md#choosing-a-route-per-bot))
- Tier the models: a strong model plans and judges, cheap or local models do routine work with checked output, and every agent has backup models of similar strength. ([Rules 14-15](wiki/topics/best-practices.md#models-and-accounts))
- Azure OpenAI works through the `/openai/v1` alias host, which makes OpenBot use the Responses API that reasoning models need when tools are on. ([Rule 16](wiki/topics/best-practices.md#models-and-accounts), [Azure OpenAI](wiki/topics/models-and-subscriptions.md#azure-openai))
- The Usage page is an estimate at API prices; the bill is the provider's. No business data through keyless free gateways. ([Rules 17-18](wiki/topics/best-practices.md#models-and-accounts))

### Roster and handoffs

- One engine and one boring, checkable task first. A team grows one agent at a time, each added after its first task worked and its measures hold. ([Rule 19](wiki/topics/best-practices.md#roster-and-handoffs))
- Role instructions are contracts. Implementer and reviewer are different agents, each task has one owner, and briefs and decision logs are files. ([Rule 20](wiki/topics/best-practices.md#roster-and-handoffs))
- Use the shared channel where a person corrects between steps. Coding agents work in their own clone and end in a pull request a person merges. ([Rules 21-22](wiki/topics/best-practices.md#roster-and-handoffs))

### Routines and reliability

- Routines are best effort: the scheduler has stopped firing and runs have lost work. Each run writes a dated record, and an automation tool outside OpenBot alerts a person when one is missing. ([Rule 23](wiki/topics/best-practices.md#routines-and-reliability))
- Check the output, not the agent's summary, and after a lost connection look for actions done twice. ([Rule 24](wiki/topics/best-practices.md#routines-and-reliability))
- Back up `openbot.db` and `~/OpenBot` every day, and watch the host's memory and disk as the team grows. ([Rules 25-26](wiki/topics/best-practices.md#routines-and-reliability))

### Browser work

- Browser traffic leaves from an address you control: sites block server addresses, and agent logins have cost users ad and social accounts. Bots are not queued for the browser, so browser tasks are scheduled apart. ([Rule 27](wiki/topics/best-practices.md#browser-work))

### OpenBot or Grok Bot

- On a computer that is always on, with plans you already pay for, OpenBot replaces Grok Bot at a fraction of the cost. On a laptop, or with no time for upkeep, Grok Bot stays. ([OpenBot and Grok Bot](wiki/topics/openbot-vs-grok-bot.md))
- Users also weigh MausBot (Apache 2.0, deeper business controls), Hermes (better memory, more setup) and OpenClaw; their views are on the same page. ([Other alternatives](wiki/topics/openbot-vs-grok-bot.md#other-alternatives-users-compare))
- The work that fits best: a research desk, a coding team under review, media and data work on the machine that holds the files, drafting, and monitoring with an outside alarm. ([Use cases](wiki/topics/use-cases.md#use-cases-the-wiki-recommends))

## Learn

Thirteen videos about OpenBot (openbot.run), chosen from 77 candidates and checked against their captions for the wiki. Each note says what the video is good for and its caveat (sponsor, affiliate link, version tested). Scored tests and long-term use teach more than tours.

- [Hermes Agent is STILL Better Than You Think! (vs Grok Bot, OpenBot, MausBot, OpenClaw) (Eric Michaud)](https://www.youtube.com/watch?v=-wd59FQc5sA) - A Hermes user compares Hermes and Synthetify OpenBot desk by desk, useful for anyone choosing between the two. Caveat: sponsor segment; Hermes user.
- [I Replaced Grok Bot With This NEW AI Agent (OpenBot) (Jon Mac)](https://www.youtube.com/watch?v=a-rVP3m5SDc) - Setup and review of Synthetify OpenBot after leaving Grok Bot, including a deals website built from a one-paragraph brief. Caveat: paid segment; sells a community.
- [I Tested 6 Grok Bot Alternatives So You Don't Have To (Flyke)](https://www.youtube.com/watch?v=2fj8c3wDp1w) - A hands-on roundup of Grok Bot alternatives, including Synthetify OpenBot building eleven bots from one prompt: a demo, not a starting point. Caveat: interface only.
- [OpenBot + Deepseek is the best Grok Bot & Muse Alternative! (AICodeKing)](https://www.youtube.com/watch?v=iuBuavIinH8) - A feature walkthrough of Synthetify OpenBot on DeepSeek, including the Vault, where agents see only a card's name and last four digits. Caveat: sponsor segment; an older version.
- [OpenBot - Full Tutorial & Setup Guide (Free Grok Bot) (Metics Media)](https://www.youtube.com/watch?v=8vo9fHFuTJs) - Synthetify OpenBot on a VPS: the one-time server install command (it expires after 15 minutes), a two-agent research and writer team on free models, a daily 07:00 brief with the laptop shut, and 'openbot status' when memory runs low. Caveat: hosting affiliate; free models only.
- [OpenBot Guide: Run on Local Model for FREE (LM Studio, Unsloth) (Superbash)](https://www.youtube.com/watch?v=CiQvUHmWKbk) - Synthetify OpenBot on a local Qwen model in LM Studio on one RTX 3060: retake detection in about 26 seconds, and a CSV that looked fine in chat but was broken. Shows why small local jobs need a program to check the output. Caveat: affiliate links; one GPU.
- [OpenBot Just Killed GrokBot and All Other Agents (Serop)](https://www.youtube.com/watch?v=DRmg-fow8co) - Synthetify OpenBot for business: an Upwork scrape every few hours with logins from the Vault feeding a pipeline dashboard, and a morning brief that failed with no reason given. Caveat: sells consulting; affiliate links.
- [OpenBot vs Grok Bot: 9 People vs SpaceX (I Read the Fine Print) (JaySym_AI)](https://www.youtube.com/watch?v=b6MupOJsXfI) - Research on Synthetify OpenBot's licence, provider terms and safety defaults rather than a tour. Caveat: no hands-on test.
- [OpenBot vs Grok Bot: A Free Way to Build AI Agents (John Aspinall)](https://www.youtube.com/watch?v=dFlaFhbrM5w) - A comparison of Synthetify OpenBot and Grok Bot with a model-tiering lesson: frontier models are not spent on renaming or moving files. Caveat: sells training.
- [OpenBot | Better than Grok Bot? (TradersPost)](https://www.youtube.com/watch?v=EsZ79kCP5kA) - A long first-look livestream of Synthetify OpenBot: one account holding several servers, one host per domain, and an agent claiming browser actions that never happened. Caveat: sponsored by a trading firm.
- [OpenBot: Do you need it for multi-agent setup? (Superbash)](https://www.youtube.com/watch?v=Am2TCXvivJA) - The clearest case for the shared channel: Claude marks video cuts, a person corrects the list, Codex makes the cuts, on the workstation that holds the footage; compared with Grok Bot and Hermes. Caveat: affiliate links; short test.
- [OpenBot: Grok Bot, Dots & Muse... But on YOUR Computer (Tested) (Agent Mode Hq)](https://www.youtube.com/watch?v=AV9n8iuHiF4) - A scored test of Synthetify OpenBot 0.52.1: a Claude researcher hands sourced facts to a GPT writer (18 of 18 against a hidden check), backup models, access levels, and checking the Linux download. Caveat: scripted; an older version.
- [You HAVE to try OpenBot (goodbye Grokbot) (Oliur Online)](https://www.youtube.com/watch?v=8iX0AcScOFM) - Three to four weeks of daily use of Synthetify OpenBot with the server on a Mac mini at home and the apps on laptop and phone; notes that the Usage page is an estimate at API prices. Caveat: business use with no licence mentioned.

## Official sources

The product's own site and repository. Read the release notes before an update: it ships several releases a week.

- [nightly-labs/openbot](https://github.com/nightly-labs/openbot) - Source of Synthetify OpenBot under PolyForm Noncommercial, with near-daily release notes and docs on the self-hosted server, Docker, multi-tenant Macs and provider terms. · 15k stars · updated 2026-12
- [Synthetify OpenBot (openbot.run)](https://openbot.run) - The vendor's site for Synthetify OpenBot: downloads, pricing, the commercial licence and guides. The comparison pages there favour the product.

## Wiki

The [wiki](wiki/README.md) is the reference behind this list: which OpenBot this is, product facts, models and subscriptions (Azure OpenAI, Claude plans and API credits, Codex, Grok), the comparison with Grok Bot, best practices with the practices that were adapted or rejected, use cases, security and governance, and every source. It is copied from my working wiki and refreshed as that changes.

## How this list is built

`data/links.csv` is maintained by hand from the wiki's sources page: one row per link, with a note on what it is good for and its caveat. There is no Notion sync for this handbook yet.

From there everything is automated and reproducible from this repo alone:

- `tools/enrich.py` checks every link and writes `data/enrichment.json`: stars, license, last push and archive state from the GitHub API, titles from YouTube oEmbed, and a plain HTTP check for everything else.
- `tools/build.py` renders this README from `data/` + `config/sections.json` + `templates/README.template.md`. The build is deterministic, so running it twice produces the same file.
- `tools/lint.py` fails on dead links, descriptions under 30 characters, duplicate names or URLs, non-https links, tracking parameters, long dashes, placeholders, thin sections and broken table-of-contents anchors.
- A weekly GitHub Action (`.github/workflows/links.yml`) re-runs the checks and opens a pull request when the README changes. `data/_dead.md` lists what needs a human look.
- The `wiki/` folder is written by a publishing script in my workspace that copies only the pages marked public, strips private blocks and links, and refuses any private term or long dash.

Nothing in this README is edited by hand. Fixes go to `data/overrides.json` (keyed by the entry id in `data/links.csv`) and the next build picks them up.

Current build: 15 entries in 2 sections, 0 field notes. Links checked: 15, dead: 0, last check: 2026-12-09. What the sync excluded and why is in `data/_report.md`.

## License

The content of this list (README, `data/` and `wiki/`) is licensed under [CC BY 4.0](LICENSE) - share and adapt it with attribution. The scripts in `tools/` are MIT licensed ([LICENSE-CODE](LICENSE-CODE)).
