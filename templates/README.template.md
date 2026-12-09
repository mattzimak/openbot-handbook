# OpenBot handbook

{{badges}}

{{header_line}}

One founder's handbook for Synthetify OpenBot (openbot.run), a desktop app that runs the coding-agent tools you already have (Claude Code, Codex, Grok CLI and others) as a team of persistent agents on your own machine or server: a self-hosted alternative to Grok Bot. CopilotKit OpenBot (open.bot), an unrelated product with the same name, is covered for comparison. This page holds the best practices by topic, the [wiki](wiki/README.md) with the evidence behind each one, and the videos worth your time.

The practices were judged against both codebases and their release notes (Synthetify OpenBot 0.87.0, CopilotKit OpenBot 1.2.13), a live Azure OpenAI test, 20 videos checked against their captions, 66 Reddit threads, Instagram and X posts and independent reviews, all read on 8 and 9 December 2026. Where the evidence is a single report, the wiki marks it unverified. Suggest a link or a correction by opening an issue (see [CONTRIBUTING.md](CONTRIBUTING.md)).

This handbook is unofficial and not affiliated with Synthetify Labs or CopilotKit. Sibling handbooks: [Grok Bot handbook](https://github.com/mattzimak/grokbot-handbook), [Claude Code handbook](https://github.com/mattzimak/claude-code-handbook).

## Contents

- [Best practices by topic](#best-practices-by-topic)
{{toc}}

{{start_here}}

## Best practices by topic

The short version. Each line links to the wiki section with the sources; the numbered rules live in [Best practices](wiki/topics/best-practices.md).

### Which OpenBot

- Two unrelated products share the name, and search engines and assistants mix them up. openbot.run is Synthetify OpenBot (a desktop app driving your own coding agents, PolyForm Noncommercial); open.bot is CopilotKit OpenBot (a governed agent workspace in containers). ([Which OpenBot](wiki/topics/which-openbot.md))
- Synthetify fits one person who already pays for coding-agent plans or holds model keys and can keep a computer on. CopilotKit fits an organisation that needs approvals and audit by policy and has an engineer to run it. ([Wiki home](wiki/README.md))

### Installing

- Name the product before installing anything. On a Mac the two must not share one user account: CopilotKit's installer wrote into Synthetify's folder of the same name. ([Rule 1](wiki/topics/best-practices.md#installing))
- Check the download: checksum and build attestation on Linux, publisher and SHA-256 on Windows. Never start the app with `--no-sandbox`. ([Rule 2](wiki/topics/best-practices.md#installing))
- Settle the licence before the first work task. Personal use is free; any work use, client work included, needs a seat since 1 December 2026, and agents are not seats. ([Licence](wiki/topics/product-facts-synthetify.md#licence))

### Where it runs

- Never under the account you work in. "Workspace only" limits where an agent writes, not what it reads, so the app runs under a separate user, on a spare machine or on a server. ([Rule 4](wiki/topics/best-practices.md#where-it-runs), [Security and governance](wiki/topics/security-and-governance.md#access-levels))
- Routines need a host that stays on: a Mac mini, a VPS, a hosted server or a cloud free tier. On a Mac the app lives in a signed-in user session, and the multi-tenant Host package is for Apple Silicon only. ([Rule 5](wiki/topics/best-practices.md#where-it-runs), [Servers and hosting](wiki/topics/product-facts-synthetify.md#servers-and-hosting))
- One host per business or client, and pinned versions on any host that runs real work: releases ship near daily. ([Rules 6-7](wiki/topics/best-practices.md#where-it-runs))

### Access and approvals

- A new agent starts at Full access with auto-approve and Computer Use on, and loads more than 200 tools. Set its access and trim its tools before its first task. ([Rule 8](wiki/topics/best-practices.md#access-and-approvals))
- Test an access level on the agent itself. "Ask first" did not ask for Codex and OpenCode agents until late November 2026. ([Rule 9](wiki/topics/best-practices.md#access-and-approvals), [Access levels](wiki/topics/security-and-governance.md#access-levels))
- Sending, publishing, paying and personal data wait for a person; skill learning stays on Ask first. ([Rules 10-11](wiki/topics/best-practices.md#access-and-approvals))
- Hard limits live in what the host lacks (no production keys, branch-only repository keys), not in instructions. The vendor's hosted pages and paid Credits are outbound paths too. ([Rule 12](wiki/topics/best-practices.md#access-and-approvals), [Data paths](wiki/topics/security-and-governance.md#data-paths-reported-by-users))

### Models and accounts

- A plan login only for agents its owner alone uses. Agents that serve other people or run unattended go on an API key or a cloud endpoint. Never paste a Claude `setup-token` into a third-party app. ([Rule 13](wiki/topics/best-practices.md#models-and-accounts), [Choosing a route](wiki/topics/models-and-subscriptions.md#choosing-a-route-per-bot))
- Codex is a harness, not a route: Codex on an API or Azure key may run unattended; Codex on a ChatGPT login may not run as a hosted or commercial service. ([Choosing a route](wiki/topics/models-and-subscriptions.md#choosing-a-route-per-bot))
- Tier the models: a strong model plans and judges, cheap or local models do routine work with checked output, and every agent has backup models of similar strength. ([Rules 14-15](wiki/topics/best-practices.md#models-and-accounts))
- Azure OpenAI works through the `/openai/v1` alias host, which makes Synthetify use the Responses API that reasoning models need when tools are on. ([Rule 16](wiki/topics/best-practices.md#models-and-accounts), [Azure OpenAI](wiki/topics/models-and-subscriptions.md#azure-openai))
- The Usage page is an estimate at API prices; the bill is the provider's. No business data through keyless free gateways. ([Rules 17-18](wiki/topics/best-practices.md#models-and-accounts))

### Roster and handoffs

- One engine and one boring, checkable task first. A team grows one agent at a time, each added after its first task worked and its measures hold. ([Rule 19](wiki/topics/best-practices.md#roster-and-handoffs))
- Role instructions are contracts. Implementer and reviewer are different agents, each task has one owner, and briefs and decision logs are files. ([Rule 20](wiki/topics/best-practices.md#roster-and-handoffs))
- Use the shared channel where a person corrects between steps. Coding agents work in their own clone and end in a pull request a person merges. ([Rules 21-22](wiki/topics/best-practices.md#roster-and-handoffs))

### Routines and reliability

- Routines are best effort: the scheduler has stopped firing and runs have lost work. Each run writes a dated record, and an automation tool outside OpenBot alerts a person when one is missing. ([Rule 23](wiki/topics/best-practices.md#routines-and-reliability))
- Check the output, not the agent's summary, and after a lost connection look for actions done twice. ([Rule 24](wiki/topics/best-practices.md#routines-and-reliability))
- Back up `openbot.db` and `~/OpenBot` every day, and watch the host's memory as the team grows. ([Rules 25-26](wiki/topics/best-practices.md#routines-and-reliability))

### CopilotKit OpenBot

- Keep its approvals on and press "Always allow" only for reads. Agents brought over AG-UI get the narrowest credentials, the provider key stays out of the Bot containers, and unwanted telemetry is switched off. Its own Claude plan sign-in is not used. ([Rule 27](wiki/topics/best-practices.md#copilotkit-openbot), [Models and subscriptions](wiki/topics/models-and-subscriptions.md#claude))

### OpenBot or Grok Bot

- On a computer that is always on, with plans you already pay for, Synthetify OpenBot replaces Grok Bot at a fraction of the cost. On a laptop, or with no time for upkeep, Grok Bot stays. ([OpenBot and Grok Bot](wiki/topics/openbot-vs-grok-bot.md))
- The work that fits best: a research desk, a coding team under review, media and data work on the machine that holds the files, drafting, and monitoring with an outside alarm. ([Use cases](wiki/topics/use-cases.md#use-cases-the-wiki-recommends))

{{sections}}

## Wiki

The [wiki](wiki/README.md) is the reference behind this list: which OpenBot is which, product facts for both, models and subscriptions (Azure OpenAI, Claude plans and API credits, Codex, Grok), the comparison with Grok Bot, best practices with the practices that were adapted or rejected, use cases, security and governance, and every source. It is copied from my working wiki and refreshed as that changes.

## How this list is built

`data/links.csv` is maintained by hand from the wiki's sources page: one row per link, with a note on what it is good for and its caveat. There is no Notion sync for this handbook yet.

From there everything is automated and reproducible from this repo alone:

- `tools/enrich.py` checks every link and writes `data/enrichment.json`: stars, license, last push and archive state from the GitHub API, titles from YouTube oEmbed, and a plain HTTP check for everything else.
- `tools/build.py` renders this README from `data/` + `config/sections.json` + `templates/README.template.md`. The build is deterministic, so running it twice produces the same file.
- `tools/lint.py` fails on dead links, descriptions under 30 characters, duplicate names or URLs, non-https links, tracking parameters, long dashes, placeholders, thin sections and broken table-of-contents anchors.
- A weekly GitHub Action (`.github/workflows/links.yml`) re-runs the checks and opens a pull request when the README changes. `data/_dead.md` lists what needs a human look.
- The `wiki/` folder is written by a publishing script in my workspace that copies only the pages marked public, strips private blocks and links, and refuses any private term or long dash.

Nothing in this README is edited by hand. Fixes go to `data/overrides.json` (keyed by the entry id in `data/links.csv`) and the next build picks them up.

{{stats}}

## License

The content of this list (README, `data/` and `wiki/`) is licensed under [CC BY 4.0](LICENSE) - share and adapt it with attribution. The scripts in `tools/` are MIT licensed ([LICENSE-CODE](LICENSE-CODE)).
