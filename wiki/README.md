---
title: OpenBot
review_by: 2027-06-09
---

# OpenBot

"OpenBot" is the name of two unrelated products, both released in August 2026 as alternatives to Grok Bot. Each runs a team of AI coworkers, each with its own memory, skills and schedule, on infrastructure the owner chooses and on models the owner chooses. At least five further projects carry the same name, and AI search engines mix the two main ones up, so every page of this wiki names which one it means.

| | Synthetify OpenBot | CopilotKit OpenBot |
|---|---|---|
| Maker | Synthetify Labs sp. z o.o., Poland | CopilotKit, United States |
| Site and code | openbot.run, github.com/nightly-labs/openbot | open.bot, github.com/CopilotKit/OpenBot |
| Shape | A desktop app (Mac, Windows, Linux) that runs the coding-agent command-line tools already on the computer (Claude Code, Codex, Grok CLI, Gemini, Hermes and others) as persistent agents | An agent workspace: a server in containers, built-in Bots on any model, sandboxed computers per person, a policy gateway with approvals and audit |
| Licence | PolyForm Noncommercial; work use needs a paid seat (EUR 10 a month for one person) | App template MIT; the server is a closed signed image and needs CopilotKit Intelligence under its own licence; commercial use is the Business plan |
| Best at | Putting existing subscriptions and keys to work, phone and chat-app access, coding handoffs | Governance: approvals by default, audit before every action, isolated computers |

## When Synthetify OpenBot fits

- The owner already pays for coding-agent plans or holds model keys and wants bots that run on them rather than on a vendor's weekly pool.
- One person runs the team for their own work, and a computer can stay on (or a Linux server or hosted server is acceptable).
- The model matters: a particular model, an Azure OpenAI or other European endpoint, a credit that makes the model free.
- Bots should hand code to Claude Code or Codex on the same machine, with the owner's own coding setup.

## When CopilotKit OpenBot fits

- An organisation needs approvals, an audit trail and per-person computers enforced by policy rather than by prompt, and has an engineer who runs Docker or Kubernetes.
- A branded agent workspace is wanted: the app is MIT and can be white-labelled, with OpenBot for Business underneath.

## When neither fits

- Nobody keeps a machine on or maintains the install. Grok Bot's hosted computer needs neither.
- Bots answer people other than the owner on a Claude subscription login. Anthropic's terms allow ordinary, individual use and forbid making an account available to anyone else (see [Models and subscriptions](topics/models-and-subscriptions.md)).
- Daily releases cannot be absorbed, or a lost chat or schedule would hurt: both products ship several releases a week, and Synthetify has open data-loss and scheduler reports (see [Security and governance](topics/security-and-governance.md)).
- The step must run the same way every time. A fixed step belongs in a script or an automation tool.

## Pages

- [Which OpenBot](topics/which-openbot.md) - the two products, the name collisions, a side-by-side table with Grok Bot and OpenMausBot
- [Product facts: Synthetify OpenBot](topics/product-facts-synthetify.md) - architecture, agents, routines, surfaces, servers, licence and prices, releases, known limits
- [Product facts: CopilotKit OpenBot](topics/product-facts-copilotkit.md) - Bots, computers, approvals, routines, licence ladder, prices, releases, known limits
- [Models and subscriptions](topics/models-and-subscriptions.md) - Azure OpenAI (tested), Claude plans and API credits, Codex, Grok CLI, the vendors' terms, costs
- [OpenBot and Grok Bot](topics/openbot-vs-grok-bot.md) - where each is better, independent verdicts, the import path
- [Best practices](topics/best-practices.md) - the wiki's numbered recommendations, and the practices it adapted or rejected
- [Use cases](topics/use-cases.md) - what users run on it, with the limits they report
- [Security and governance](topics/security-and-governance.md) - access levels, credentials, telemetry, data loss reports, data residency
- [Sources](sources.md) - repositories, vendor pages, Reddit, YouTube, Instagram, X, reviews
- [Changelog](CHANGELOG.md)

These pages are generated from a working wiki and are refreshed as it changes. Suggest a correction by opening an issue.
