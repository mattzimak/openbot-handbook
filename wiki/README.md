---
title: OpenBot
review_by: 2027-06-09
---

# OpenBot

Synthetify OpenBot (openbot.run, github.com/nightly-labs/openbot) is a desktop app, released in August 2026 as an alternative to Grok Bot, that runs a team of AI coworkers, each with its own memory, skills and schedule, on the owner's computer or server and on models the owner chooses. Several unrelated projects share the name; [Which OpenBot](topics/which-openbot.md) sorts them out. This wiki covers Synthetify OpenBot only, and "OpenBot" on its pages means that product.

| | Synthetify OpenBot |
|---|---|
| Maker | Synthetify Labs sp. z o.o., Poland |
| Site and code | openbot.run, github.com/nightly-labs/openbot; community r/OpenBot_, where the maintainer answers |
| Shape | A desktop app (Mac, Windows, Linux) that runs the coding-agent command-line tools already on the computer (Claude Code, Codex, Grok CLI, Gemini, Hermes and others) as persistent agents, with phone apps and a Linux server mode |
| Licence | PolyForm Noncommercial; work use needs a paid seat (EUR 10 a month for one person) |
| Best at | Putting existing subscriptions and keys to work, phone and chat-app access, coding handoffs |
| Weakest at | Upkeep: a machine must stay on, releases come almost daily, few built-in connectors, full access by default |

## When it fits

- The owner already pays for coding-agent plans or holds model keys and wants bots that run on them rather than on a vendor's weekly pool.
- One person runs the team for their own work, and a computer can stay on (or a Linux server or hosted server is acceptable).
- The model matters: a particular model, an Azure OpenAI or other European endpoint, a credit that makes the model free.
- Bots should hand code to Claude Code or Codex on the same machine, with the owner's own coding setup.

## When it does not fit

- Nobody keeps a machine on or maintains the install. Grok Bot's hosted computer needs neither; the most upvoted reply in the largest Reddit migration thread gives the same advice (see [OpenBot and Grok Bot](topics/openbot-vs-grok-bot.md)).
- The work depends on built-in connectors such as Gmail or finance tools: users report few native connectors, with most reached through Composio (see [Use cases](topics/use-cases.md)).
- Bots answer people other than the owner on a Claude subscription login. Anthropic's terms allow ordinary, individual use and forbid making an account available to anyone else (see [Models and subscriptions](topics/models-and-subscriptions.md)).
- Daily releases cannot be absorbed, or a lost chat or schedule would hurt: OpenBot ships several releases a week and has open data-loss and scheduler reports (see [Security and governance](topics/security-and-governance.md)).
- The step must run the same way every time. A fixed step belongs in a script or an automation tool.

## Pages

- [Which OpenBot](topics/which-openbot.md) - which OpenBot this wiki covers, the name collisions, a side-by-side table with Grok Bot and OpenMausBot
- [Product facts: Synthetify OpenBot](topics/product-facts-synthetify.md) - architecture, agents, routines, surfaces, servers, licence and prices, releases, known limits
- [Models and subscriptions](topics/models-and-subscriptions.md) - Azure OpenAI (tested), Claude plans and API credits, Codex, Grok CLI, the vendors' terms, costs
- [OpenBot and Grok Bot](topics/openbot-vs-grok-bot.md) - where each is better, independent verdicts, the import path
- [Best practices](topics/best-practices.md) - the wiki's numbered recommendations, and the practices it adapted or rejected
- [Use cases](topics/use-cases.md) - what users run on it, with the limits they report
- [Security and governance](topics/security-and-governance.md) - access levels, credentials, telemetry, data loss reports, data residency
- [Repositories and git access](topics/repositories-and-git-access.md) - the built-in GitHub connector read from the code, eight ways to give a host repository access compared, the recommendation, incidents
- [Sources](sources.md) - repositories, vendor pages, Reddit, YouTube, Instagram, X, reviews
- [Changelog](CHANGELOG.md)

These pages are generated from a working wiki and are refreshed as it changes. Suggest a correction by opening an issue.
