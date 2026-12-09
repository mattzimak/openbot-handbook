---
title: OpenBot - models and subscriptions
review_by: 2027-03-09
---

# OpenBot - models and subscriptions

Both OpenBots run on models the owner brings. This page covers the four routes that matter in practice: Azure OpenAI, Claude, Codex and Grok, with what the vendors' terms allow on each.

## Azure OpenAI

### What Azure accepts (live test, 2026-12-09)

A test against an Azure OpenAI resource sent one prompt with one function tool to each deployment on each API surface. A pass is HTTP 200 with a real function call in the answer.

| Deployment | Chat Completions, no tools | Chat Completions with a function tool | Responses API with a function tool |
|---|---|---|---|
| gpt-6.2-astra | 200 | **400** | 200 |
| gpt-6-astra | 200 | **400** | 200 |
| gpt-5.6-sol | 200 | 200, also streamed | 200 |
| gpt-5.5 | 200 | 200, also streamed | 200 |

- The 400 reads "Function tools with reasoning_effort are not supported for this model in /v1/chat/completions. To use function tools, use /v1/responses or set reasoning_effort to 'none'." Setting `reasoning_effort` to `none` is itself refused ("Supported values are: 'low', 'medium', 'high', and 'xhigh'"). The result is the same on the classic deployment path and on the v1 path, with either auth header, streamed or not.
- So the astra models do agent work **only over the Responses API**. A client that speaks only Chat Completions must use gpt-5.6-sol or gpt-5.5.
- The v1 path (`https://<resource>.../openai/v1/`) needs no `api-version`, takes the deployment name as `model`, and accepts both `Authorization: Bearer <key>` and `api-key: <key>`.
- A resource created in Azure AI Foundry is shown with the host `<resource>.cognitiveservices.azure.com`. The same resource also answers on `<resource>.openai.azure.com` and `<resource>.services.ai.azure.com` (Responses with a tool: 200 on both hosts, both auth headers). The host matters to Synthetify OpenBot, below.
- OpenAI's own API returns the same errors for gpt-5.6 and every gpt-6 model, as CopilotKit's code records (`shared/model-providers.ts:278-310` in CopilotKit/OpenBot).

### Synthetify OpenBot on Azure

Two routes work; both were confirmed in the source and changelog, not in a running install.

**Route 1: a custom OpenAI-compatible endpoint.** Fields: name, base URL, API key (sent as `Authorization: Bearer`), a model list (up to 64, each with an optional context window, output limit, reasoning efforts and image or PDF input), up to 32 extra headers, and the harness, OpenCode (default) or Pi (`packages/contracts/src/ipc-custom-providers.ts`).

- The OpenCode harness speaks Chat Completions by default. It switches to the Responses API only when the endpoint has an API key, uses https, and is either `api.openai.com/v1` or a host ending in `.openai.azure.com` or `.services.ai.azure.com` with the path `/openai/v1` (`usesResponsesApi` in `src/backend/opencode-config.ts`).
- Therefore the base URL is `https://<resource>.openai.azure.com/openai/v1`, not the `cognitiveservices.azure.com` host the Azure portal shows. On the portal host the harness falls back to Chat Completions and every astra turn with a tool fails with the 400 above.
- Model ids are the deployment names. A second deployment (for example gpt-5.6-sol) can be set as a backup model; up to eight are allowed (`docs/architecture/providers.md:1880-1925`).
- History: in 0.52.0 every Azure v1 turn failed with that 400 (issue #3454); pull request #3486, merged 2026-10-27, moved Azure v1 endpoints to the Responses API with `store: false`. An end-to-end test script for Azure v1 sits in `scripts/opencode-azure-responses-e2e.ts`.
- No `api-version` field exists; the older deployment-style URLs with `?api-version=` are not handled [VERIFY].

**Route 2: Codex agents through `~/.codex/config.toml`.** Codex agents run under the owner's normal Codex home and read its configuration, including a custom `model_provider` with its own `base_url` (supported since 0.69.0; the model picker then shows "Uses <provider> from your Codex CLI settings") (`src/backend/agent/codex-model-source.ts`; `CHANGELOG.md:10692`, `9389`).

- A Codex provider that points at Azure's Responses API, directly or through a local proxy, therefore carries over to OpenBot's Codex agents [VERIFY in a running install].
- OpenBot's own Codex environment variable `OPENAI_BASE_URL` must stay empty: when set, OpenBot passes `-c model_provider=openbot_environment` and replaces the `config.toml` provider for that run (`src/backend/provider-drivers.ts:21-33`).
- Hosted web search stays on for Azure hosts (`CHANGELOG.md:1682`).

### CopilotKit OpenBot on Azure

- There is no native Azure provider; Azure goes through "any OpenAI-compatible endpoint" (`app/src/lib/ai-connection/providers.ts`). Settings: `OPENAI_BASE_URL=https://<resource>.openai.azure.com/openai/v1/`, `OPENAI_API_KEY=<Azure key>`, `BOT_MODEL=<deployment name>`. The engine passes them to the OpenAI SDK (`agent-langgraph-ts/src/models.ts:256-300`). Not tested live for this wiki [VERIFY].
- The API is chosen by the model name: names matching `gpt-5.4` and later, `gpt-6` and later, `-pro` and `-codex` get the Responses API, the rest Chat Completions (`requiresResponsesApi`, `shared/model-providers.ts`). A deployment named `gpt-6.2-astra` matches. A deployment with a custom name (for example `prod-chat`) does not, and then needs `COPILOTKIT_OPENAI_API=responses` (`docs/configuration.md:136`, `400`).
- The model picker lists the endpoint's `/models`; on Azure that may list models rather than deployments [VERIFY]. Entra ID sign-in has no code path; only static keys work.

### Where Azure processes the data

Stored data stays in the resource's Azure geography, but inference is processed according to the deployment type (Microsoft Learn, "Deployment types", read 2026-12-09):

| Deployment type | Inference processed |
|---|---|
| Global Standard | In any Azure region |
| Data Zone Standard | Only inside the data zone (EU, US or Asia Pacific) |
| Standard (regional) | Inside the chosen geography |

A resource in an EU region with Global Standard deployments does not keep inference in the EU. A setup that must keep personal data in the EU uses a Data Zone Standard deployment, which has its own quota pool.

## Claude

### What Anthropic allows (read 2026-12-09)

- **Subscription sign-in is for ordinary use of Claude Code and Anthropic's own apps.** Anthropic "does not permit third-party developers to offer Claude.ai login into their own applications, or to route requests through Free, Pro, Max, or Ultra plan credentials on behalf of their users", and developers "may not collect, store, or intermediate Claude.ai credentials or session tokens" (https://code.claude.com/docs/en/legal-and-compliance).
- **The unmodified binary is carved out.** The same page does not "prevent an end user from signing in to the unmodified Claude Code binary with their own Claude subscription, including where a platform hosts Claude Code".
- **Limits assume one person.** "Advertised usage limits for Pro, Max, and Ultra plans assume ordinary, individual usage of Claude Code and the Agent SDK"; enforcement may come "without prior notice" (same page).
- **Agent SDK and `claude -p` draw on the plan.** The planned change was paused on 2026-06-15; as of the update of 2026-10-07, the Agent SDK and `claude -p` signed in with a plan still draw from the plan's limits (https://support.claude.com/en/articles/15036540).
- **No sharing.** The Consumer Terms forbid making "your Account available to anyone else" (https://www.anthropic.com/legal/consumer-terms).
- **The rules moved five times in 2026**: third-party clients imitating Claude Code were blocked on 2026-01-09; subscriptions stopped covering third-party harnesses on 2026-04-04; that was reversed on 2026-05-13; the follow-up was paused on 2026-06-15; monthly API credits for Max, Ultra and Team arrived on 2026-10-07 (primary pages and named press; see Sources).

### The two OpenBots against those rules

| | Synthetify OpenBot | CopilotKit OpenBot |
|---|---|---|
| How it signs in to a Claude plan | Runs the official `claude` binary; Connect runs `claude auth login --claudeai`, the login happens on Anthropic's page, and the token stays with the CLI (`docs/provider-terms.md:15-31`) | Its own OAuth flow with Claude Code's public client id, scope `user:inference`, and a one-year plan token kept by the app (`desktop/src-tauri/src/claude_sign_in.rs`) |
| Inside Anthropic's carve-out | Yes for the owner's own use: unmodified binary, own sign-in | No: a third-party app offering Claude.ai login and storing the token is the case the legal page excludes |
| Vendor's own risk statement | "Not clear" for own work on own computer; "High" when team members use Claude agents on the host (`docs/provider-terms.md:63-65`) | "Each provider's own terms decide whether a consumer plan may be used inside a product an organization runs" (`docs/configuration.md:293-310`) |
| Other notes | Reads the macOS keychain item of the Claude Code login to show sign-in status, although its terms page says it does not read the credentials (`src/backend/claude-stored-sign-in.ts`) | Shows a warning that Bots stop when the plan's Agent SDK pool is empty (`provider.rs:104-110`) |

Never paste a `claude setup-token` token into either app: storing a plan token in a third-party app is what the legal page forbids.

### Routes that are always allowed

- **An API key.** In Synthetify OpenBot, set `ANTHROPIC_API_KEY`, or `ANTHROPIC_BASE_URL` with `ANTHROPIC_AUTH_TOKEN`, in Settings, Providers, Claude, Environment (encrypted at rest) (`docs/architecture/providers.md:1826-1878`). Setting it in the `env` block of `~/.claude/settings.json` also works, but that block applies to every Claude Code session on the machine and would move the owner's own interactive Claude Code to API billing. In CopilotKit OpenBot: `ANTHROPIC_API_KEY` and `BOT_PROVIDER=anthropic`.
- **Monthly API credits from Max and Ultra plans.** Each Ultra plan includes USD 200 a month of API credits (Max USD 100) in one linked Claude Console organisation, with no rollover. They cover the Claude API, Managed Agents, the Agent SDK and `claude -p` run with an API key from that organisation; they do not cover interactive Claude Code, extra usage or cloud platforms. Each Console organisation receives credits from one plan only, so two plans need two organisations. When the credits run out, requests stop unless credits were bought (https://support.claude.com/en/articles/17154008).
- **A cloud platform.** `CLAUDE_CODE_USE_BEDROCK`, `CLAUDE_CODE_USE_VERTEX`, `CLAUDE_CODE_USE_FOUNDRY` or a gateway; Synthetify OpenBot passes these through (`src/backend/claude-client.ts:286-314`). A gateway credential switches billing to the credential owner per token.

### Models offered

Synthetify OpenBot reads the model list from the Agent SDK at run time; its fallback list is Haiku 5.5, Opus 5.5, Fable 5, Opus 5 and Sonnet 5, with effort from low to max (`src/backend/agent/provider-models.ts:251-290`). On Ultra, Fable is capped at half of the weekly limit (https://claude.com/pricing).

## Codex and ChatGPT plans

- OpenAI's app-server documentation: "App-server authentication has never been permitted for commercial or hosted services" (https://developers.openai.com/codex/app-server). A local desktop app driving Codex on the owner's own ChatGPT login is allowed; a hosted server running Codex on ChatGPT logins for a team is not.
- Codex on an API key, including an Azure key, is governed by the key provider's terms instead.

## Grok

- Synthetify OpenBot runs `grok agent stdio` with the owner's `grok login` or `XAI_API_KEY` (`README.md:203`). With a `grok login` the CLI ignores `XAI_API_KEY` (`docs/architecture/providers.md:1863-1866`).
- xAI allows the Grok CLI "interactively, headlessly in scripts or bots, or through the Agent Client Protocol (ACP) in other apps" (https://docs.x.ai/build/overview).
- Usage on an X Subscription draws on the seat's shared weekly pool, the same pool that Grok Bot uses (https://docs.x.ai/x-subscription/grok-bot). Running Grok agents in OpenBot and bots in Grok Bot on one seat spends one pool.
- CopilotKit OpenBot has an xAI preset for an API key.

## Gemini

- The maintainer's reading: Google's updated terms allow running the official, unmodified Antigravity runtime over ACP, including as a subagent ([r/OpenBot_ 1y86s3n](https://www.reddit.com/r/OpenBot_/comments/1y86s3n/)).
- Synthetify switched off Gemini account pooling "because automatically switching accounts can put them at risk of suspension by Google"; each Gemini agent stays on its selected account ([r/OpenBot_ 1ybvsp6](https://www.reddit.com/r/OpenBot_/comments/1ybvsp6/)). Users in the same thread report Antigravity bans [VERIFY], and Antigravity usage is counted apart from the Gemini web app.
- Users warn against routing Claude or GPT models through the Gemini Antigravity allowance ([r/OpenBot_ 1ydz9ad](https://www.reddit.com/r/OpenBot_/comments/1ydz9ad/)).

## Choosing a route per bot

| Bot is used by | Claude | OpenAI models | Grok |
|---|---|---|---|
| The owner only, on the owner's machine | Own Claude login through the unmodified binary (Synthetify), or an API key | Azure key (Responses for astra models), or own ChatGPT login in a local app | Own `grok login` |
| Other people, or for clients | API key only (Console credits, a cloud platform) | Azure key or OpenAI API key | `XAI_API_KEY` or the seat of the person who uses it |
| Nobody: routines, webhooks, scheduled runs | API key (the vendor rates unattended plan use "Not clear") | Azure key, through the custom endpoint or a Codex provider in `config.toml`; not a ChatGPT login, which OpenAI does not permit for hosted or commercial services | `XAI_API_KEY` |

Codex is a harness, not a model route: Codex signed in with a ChatGPT plan and Codex pointed at an Azure key are different cases. A scheduled agent that should not draw on any plan runs Codex, or the OpenCode harness, on the Azure key.

## Costs

| Item | Cost |
|---|---|
| Synthetify OpenBot | Free for noncommercial use; EUR 10 a month per person for work |
| CopilotKit OpenBot | Free Desktop; Cloud USD 5 per user after 500 runs; Business up to USD 29 per active user plus 5 % above USD 5,000 of model spend |
| Grok Bot, for comparison | USD 30 a month per account on Premium |
| An always-on bot on gpt-6.2-astra at OpenAI list price (USD 8 per million input, 40 per million output) | About USD 24 a day for 2 million input and 0.2 million output tokens, about USD 720 a month (estimate) |
| Mac kept on as the host | About USD 2 to 4 a month of power for a Mac mini class machine (estimate) |

Synthetify's Usage page shows what each agent's work would cost at API prices. On a plan login that is not money spent; on an API key or an Azure endpoint the real figure is the provider's bill, which is what the budget alert watches.

Model price drives the API routes more than the product does. The one scored test of CopilotKit OpenBot cost USD 17.57 for two jobs on Claude Sonnet through an API key and 6 cents on DeepSeek, because an agent resends its context at every step and repeated input is nearly free on DeepSeek (Tengency AI videos, 2026-11-01 and 2026-11-17).

## Sources

- Live Azure test, 2026-12-09: one Azure OpenAI resource, deployments gpt-6.2-astra, gpt-6-astra, gpt-5.6-sol and gpt-5.5, classic and v1 paths, both auth headers; plus the two alias hosts.
- Synthetify OpenBot at commit 35b1a4a6; CopilotKit OpenBot at commit 77b2659e; issue #3454 and pull request #3486 in nightly-labs/openbot.
- Anthropic: legal and compliance page, Agent SDK overview, Consumer Terms, help articles 15036540, 17154008, 17728952 (Ultra plan), read 2026-12-09. Enforcement history: TechCrunch 2026-04-04, VentureBeat on the 2026-05-13 reversal, Hacker News item 47633396.
- OpenAI: Codex app-server and pricing pages, read 2026-12-09.
- xAI: Grok Build overview, headless scripting, X Subscription pricing and Grok Bot pages, read 2026-12-09.
- Microsoft Learn, "Deployment types for Azure AI Foundry Models", read 2026-12-09.
