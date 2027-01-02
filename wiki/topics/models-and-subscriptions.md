---
title: OpenBot - models and subscriptions
review_by: 2027-03-09
---

# OpenBot - models and subscriptions

OpenBot runs on models the owner brings. This page covers the routes that matter in practice, Azure OpenAI, Claude, Codex, Grok and Gemini, with what the vendors' terms allow on each, what users report, and what it costs.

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
- A resource created in Azure AI Foundry is shown with the host `<resource>.cognitiveservices.azure.com`. The same resource also answers on `<resource>.openai.azure.com` and `<resource>.services.ai.azure.com` (Responses with a tool: 200 on both hosts, both auth headers). The host matters to OpenBot, below.
- OpenAI's own API is reported to return the same errors for gpt-5.6 and every gpt-6 model when function tools and reasoning effort are combined on Chat Completions [VERIFY: read in another project's code, not tested on OpenAI].

### OpenBot on Azure

Two routes work. Route 1 was confirmed in a running install (0.88.0 on macOS, 2026-12-12, see below); route 2 only in the source and changelog. No Reddit thread read for this wiki (September to early December 2026) reports OpenBot on Azure OpenAI; the only Azure mention is a six-person business that chose LibreChat on a private Azure VM instead ([r/AI_Agents 1xuqnj3](https://www.reddit.com/r/AI_Agents/comments/1xuqnj3/)).

**Route 1: a custom OpenAI-compatible endpoint.** Fields: name, base URL, API key (sent as `Authorization: Bearer`), a model list (up to 64, each with an optional context window, output limit, reasoning efforts and image or PDF input), up to 32 extra headers, and the harness, OpenCode (default) or Pi (`packages/contracts/src/ipc-custom-providers.ts`).

- The OpenCode harness speaks Chat Completions by default. It switches to the Responses API only when the endpoint has an API key, uses https, and is either `api.openai.com/v1` or a host ending in `.openai.azure.com` or `.services.ai.azure.com` with the path `/openai/v1` (`usesResponsesApi` in `src/backend/opencode-config.ts`).
- Therefore the base URL is `https://<resource>.openai.azure.com/openai/v1`, not the `cognitiveservices.azure.com` host the Azure portal shows. On the portal host the harness falls back to Chat Completions and every astra turn with a tool fails with the 400 above.
- Model ids are the deployment names. A second deployment (for example gpt-5.6-sol) can be set as a backup model; up to eight are allowed (`docs/architecture/providers.md:1880-1925`).
- History: in 0.52.0 every Azure v1 turn failed with that 400 (issue #3454); pull request #3486, merged 2026-10-27, moved Azure v1 endpoints to the Responses API with `store: false`. An end-to-end test script for Azure v1 sits in `scripts/opencode-azure-responses-e2e.ts`.
- Running install, 2026-12-12, version 0.88.0 on macOS, gpt-6.2-astra through the OpenCode harness: the agent raised a question card through OpenBot's own question tool, ran a shell command and reported its output, with no 400. Form values: provider ID (lowercase letters, numbers, hyphens, underscores), display name, the base URL above, the API key, model ID `gpt-6.2-astra`, context window 1,050,000, max output 128,000, efforts Low, Medium, High, Extra high and Max, accepts Images. Azure answered a function-tool request at each of those five efforts. None is refused by the model, and Minimal was not tested, so both stay unticked.
- Find models is of little use on Azure: the v1 `/models` list returned 517 catalogue entries, not the resource's deployments. The deployment name is typed by hand.
- After the form is saved, the key does not appear in plain text in OpenBot's data folder; the base URL does (`openbot-custom-providers-v1.json`, mode 600).
- Key handoff without typing it (2026-12-17, two hosts): the owner pastes the key into the API key field. A helper put each key on the owner's clipboard only after a live Responses call with it returned 200, then watched the provider file and cleared the clipboard the moment the provider showed a stored secret, or after 20 minutes if nothing was saved. Both saves showed up within seconds. An 84-character Azure key was stored as a 156-character value, so the file holds an encoded or encrypted form, not the key [VERIFY the scheme]. The clipboard matters because any program running as that macOS user can read it.
- A saved custom provider becomes the selected default on the first-run screen, so the first agent starts on it, at effort Medium. That agent's permission was **Full access** by default.
- Small turns carry a large prompt: the first greeting and one echo command, plus five tiny direct API tests, came to 12 requests and about 279,000 input tokens on the Azure meter.
- No `api-version` field exists; the older deployment-style URLs with `?api-version=` are not handled [VERIFY].
- Several models on one endpoint (0.89.0, 2026-12-17): one custom provider can list the frontier model, its previous version and a fast tier, each as its own row. Live test on Azure Global Standard, Responses API, one function tool: `gpt-6.3-astra` answered with a real call in about 4.3 s, `gpt-6-luna` in about 2.7 s. Efforts each model accepted: 6.3 Astra low, medium, high, xhigh and max, refusing none and minimal (as 6.2 does); Luna none, low, medium, high, xhigh and max, refusing minimal only. Tick only the efforts that answered. Azure's catalogue states no context window for these models, so those fields can stay empty.
- How to use the extra models: one model per agent, chosen by its role; nothing in OpenBot runs two models on the same turn. The frontier model stays on agents whose output a person reads; a fast tier earns an agent only after a side-by-side run on a real brief shows it reaches the same bar (triage, tagging, feed summaries are the usual candidates). Lowering the effort of the frontier model is the cheaper first test before changing model. The previous version is the backup model for availability, not a quiet downgrade.
- Form trap: the Efforts menu stays open between ticks, and Escape closes the whole settings dialog, dropping the unsaved form. Close the menu by clicking outside it, then Submit.
- Images on Azure (2027-01-02): an image model such as `gpt-image-2.6-sunburst` is deployed next to the chat models and answers on `<base URL>/images/generations` and `/images/edits` with the same key. It is not an agent model, so it does not go into the provider's model list; an agent reaches it with a small script. OpenBot keeps the provider key inside the app, so that script needs its own copy of the key. An Azure key opens every model of its resource, and every agent of the same system user can read the file, so use the resource's second key, which can be replaced without touching the chat models [VERIFY a run from inside an agent].
- Provider names without "/" (0.89.0, 2026-12-17): the agent model picker splits a provider's display name at "/" and shows only part of it, so a name like "Azure OpenAI / team" is cut. Rename the provider without a slash.
- Editing a saved provider: the API key field reads "A key is saved. Leave this empty...". Leaving it empty keeps the stored key, so models or efforts can be changed without handling the key again.
- A fast tier and the previous version on one provider pair well with backup models: an agent on the frontier model gets the previous version as its backup (Agent settings > Backup models). With "Ask before switching" off, the switch is automatic on a usage limit or a provider error before the agent has done any work. Measured on Azure through the OpenCode harness, one small real task per model (a spot check, not a benchmark): frontier model 7 steps in 22 s, previous version 3 steps in 9 s, fast tier 3 steps in 3 s. Effort comes down before the model gets smaller.

**Route 2: Codex agents through `~/.codex/config.toml`.** Codex agents run under the owner's normal Codex home and read its configuration, including a custom `model_provider` with its own `base_url` (supported since 0.69.0; the model picker then shows "Uses <provider> from your Codex CLI settings") (`src/backend/agent/codex-model-source.ts`; `CHANGELOG.md:10692`, `9389`).

- A Codex provider that points at Azure's Responses API, directly or through a local proxy, therefore carries over to OpenBot's Codex agents [VERIFY in a running install].
- OpenBot's own Codex environment variable `OPENAI_BASE_URL` must stay empty: when set, OpenBot passes `-c model_provider=openbot_environment` and replaces the `config.toml` provider for that run (`src/backend/provider-drivers.ts:21-33`).
- Hosted web search stays on for Azure hosts (`CHANGELOG.md:1682`).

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

### OpenBot against those rules

| | OpenBot |
|---|---|
| How it signs in to a Claude plan | Runs the official `claude` binary; Connect runs `claude auth login --claudeai`, the login happens on Anthropic's page, and the token stays with the CLI (`docs/provider-terms.md:15-31`) |
| Inside Anthropic's carve-out | Yes for the owner's own use: unmodified binary, own sign-in |
| Vendor's own risk statement | "Not clear" for own work on own computer; "High" when team members use Claude agents on the host (`docs/provider-terms.md:63-65`) |
| Other notes | Reads the macOS keychain item of the Claude Code login to show sign-in status, although its terms page says it does not read the credentials (`src/backend/claude-stored-sign-in.ts`) |

Never paste a `claude setup-token` token into OpenBot or any other third-party app: storing a plan token in a third-party app is what the legal page forbids.

### What users report

- A Claude plan works through the official CLI; users call the setup "very easy" ([r/OpenBot_ 1ydz9ad](https://www.reddit.com/r/OpenBot_/comments/1ydz9ad/)). The maintainer's position on ban risk is the same as the carve-out: a Claude plan runs the official, unmodified Claude Code CLI ([r/OpenBot_ 1y86s3n](https://www.reddit.com/r/OpenBot_/comments/1y86s3n/)).
- Working combinations reported: a ChatGPT plan through Codex with a Claude plan through Claude Code, on an isolated Windows remote-desktop machine ([r/SelfHostedAI 1xgstht](https://www.reddit.com/r/SelfHostedAI/comments/1xgstht/)); ChatGPT Plus, Claude Pro and Google AI Pro side by side for occasional tasks (r/OpenBot_ 1y86s3n); Mistral and Claude ("works fine", [r/MistralAI 1y287dc](https://www.reddit.com/r/MistralAI/comments/1y287dc/)).
- One heavy user finds two USD 20 plans enough ([r/OpenBot_ 1yfdg01](https://www.reddit.com/r/OpenBot_/comments/1yfdg01/)) [VERIFY: single user].
- Claude Haiku on an API key refused to solve booking CAPTCHAs, as did GLM and DeepSeek ([r/GrokBot 1xcr8na](https://www.reddit.com/r/GrokBot/comments/1xcr8na/)).
- A USD 45 "Claude Max" reseller advertised in r/OpenBot_ drew replies warning of stolen accounts or a weaker model ([r/OpenBot_ 1y8moa8](https://www.reddit.com/r/OpenBot_/comments/1y8moa8/)). A resold plan is also outside the Consumer Terms.

### Routes that are always allowed

- **An API key.** In OpenBot, set `ANTHROPIC_API_KEY`, or `ANTHROPIC_BASE_URL` with `ANTHROPIC_AUTH_TOKEN`, in Settings, Providers, Claude, Environment (encrypted at rest) (`docs/architecture/providers.md:1826-1878`). Setting it in the `env` block of `~/.claude/settings.json` also works, but that block applies to every Claude Code session on the machine and would move the owner's own interactive Claude Code to API billing.
- **Monthly API credits from Max and Ultra plans.** Each Ultra plan includes USD 200 a month of API credits (Max USD 100) in one linked Claude Console organisation, with no rollover. They cover the Claude API, Managed Agents, the Agent SDK and `claude -p` run with an API key from that organisation; they do not cover interactive Claude Code, extra usage or cloud platforms. Each Console organisation receives credits from one plan only, so two plans need two organisations. When the credits run out, requests stop unless credits were bought (https://support.claude.com/en/articles/17154008).
- **A cloud platform.** `CLAUDE_CODE_USE_BEDROCK`, `CLAUDE_CODE_USE_VERTEX`, `CLAUDE_CODE_USE_FOUNDRY` or a gateway; OpenBot passes these through (`src/backend/claude-client.ts:286-314`). A gateway credential switches billing to the credential owner per token.

### Models offered

OpenBot reads the model list from the Agent SDK at run time; its fallback list is Haiku 5.5, Opus 5.5, Fable 5, Opus 5 and Sonnet 5, with effort from low to max (`src/backend/agent/provider-models.ts:251-290`). On Ultra, Fable is capped at half of the weekly limit (https://claude.com/pricing). Seen on 0.89.0 with a Claude login in a pool (2026-12-17): Fable 5.2, 5.1 and 5, Opus, Sonnet and Haiku 5.5, Opus and Sonnet 5, Opus 4.8 to 4.6, Sonnet 4.6 and Haiku 4.5. Effort can be Low, Medium, High, Extra high or Max. A sensible split: the strongest model at Max for a rare, high-stakes draft that the owner starts and reviews (a grant due tomorrow), and a lower tier for agents that run every day, because Fable draws hardest on the plan's limit.

## Codex and ChatGPT plans

- OpenAI's app-server documentation: "App-server authentication has never been permitted for commercial or hosted services" (https://developers.openai.com/codex/app-server). A local desktop app driving Codex on the owner's own ChatGPT login is allowed; a hosted server running Codex on ChatGPT logins for a team is not.
- Codex on an API key, including an Azure key, is governed by the key provider's terms instead.
- Users note that the Codex provider brings image generation into OpenBot; without it, or with a model that has none (Claude), images use the paid OpenBot Credits ([r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/), [r/OpenBot_ 1yf9qvw](https://www.reddit.com/r/OpenBot_/comments/1yf9qvw/)).

## Grok

- OpenBot runs `grok agent stdio` with the owner's `grok login` or `XAI_API_KEY` (`README.md:203`). With a `grok login` the CLI ignores `XAI_API_KEY` (`docs/architecture/providers.md:1863-1866`).
- xAI allows the Grok CLI "interactively, headlessly in scripts or bots, or through the Agent Client Protocol (ACP) in other apps" (https://docs.x.ai/build/overview).
- Usage on an X Subscription draws on the seat's shared weekly pool, the same pool that Grok Bot uses (https://docs.x.ai/x-subscription/grok-bot). Running Grok agents in OpenBot and bots in Grok Bot on one seat spends one pool.

## Gemini

- The maintainer's reading: Google's updated terms allow running the official, unmodified Antigravity runtime over ACP, including as a subagent ([r/OpenBot_ 1y86s3n](https://www.reddit.com/r/OpenBot_/comments/1y86s3n/)).
- Synthetify switched off Gemini account pooling "because automatically switching accounts can put them at risk of suspension by Google"; each Gemini agent stays on its selected account ([r/OpenBot_ 1ybvsp6](https://www.reddit.com/r/OpenBot_/comments/1ybvsp6/)). In the same thread the maintainer writes that pooling is "what got us banned from Antigravity"; Antigravity usage is counted apart from the Gemini web app.
- Users warn against routing Claude or GPT models through the Gemini Antigravity allowance ([r/OpenBot_ 1ydz9ad](https://www.reddit.com/r/OpenBot_/comments/1ydz9ad/)). The same thread reports that a Gemini Pro plan offers only one model option in OpenBot [VERIFY].
- The Composio and Zapier MCP servers failed with the Antigravity (Gemini AI Pro) provider for one user ([r/OpenBot_ 1y2hcwc](https://www.reddit.com/r/OpenBot_/comments/1y2hcwc/)).
- The largest migration thread runs OpenBot on a Gemini Pro annual plan, USD 86 a year (r/GrokBot 1y514vi, below).

## GitHub Copilot

- OpenBot runs GitHub's own Copilot CLI over ACP. Download on the GitHub Copilot row in More providers installs and pins `copilot`, and OpenBot starts it with `copilot --acp`. Sign in opens GitHub's sign-in page in the browser, and the CLI keeps the sign-in in the system keychain. A `COPILOT_GITHUB_TOKEN`, `GH_TOKEN` or `GITHUB_TOKEN` set for OpenBot takes precedence, and Disconnect cannot remove it. Copilot agents run on the host computer (`README.md:288-295`, read 2026-12-17).
- It needs a GitHub account with a Copilot plan, Business and Enterprise seats included. Through it, an OpenBot agent can use the models that the plan and the organization's model policy allow. A new OpenAI model can reach a Copilot plan before an Azure AI Foundry deployment of it is open to a given subscription (seen 2026-12-17 for GPT-6.3 Astra; [VERIFY] the model id and multiplier in the CLI's model list after sign-in).
- Billing differs from Azure. Each prompt to the Copilot CLI uses one premium request, multiplied by the model's rate. Each plan has a monthly allowance per user that resets on the 1st at 00:00 UTC, and use beyond it is billed only if the organization enables overages. The multipliers "are subject to change" ([GitHub docs, Copilot requests](https://docs.github.com/en/copilot/reference/copilot-billing/request-based-billing-legacy/copilot-requests), [premium requests](https://docs.github.com/en/copilot/reference/copilot-billing/request-based-billing-legacy/github-copilot-premium-requests), read 2026-12-17 via Context7). The Copilot SDK lists each model's multiplier and token prices (`models.list`).
- For a scheduled or unattended agent, each run's prompts come out of the same seat allowance as the person's own Copilot use, so a busy routine can use up the month. A seat from an employer's or client's organization also brings that organization's usage policy and data terms; work for other companies on it is a question for that organization.

## API keys, routers and local models

- Adding an API key: Server settings, Providers, Add API key, pick a model, send a test message (maintainer, [r/OpenBot_ 1y80nsq](https://www.reddit.com/r/OpenBot_/comments/1y80nsq/)).
- OpenRouter is used to keep spend and model choice under control ([r/GrokBot 1ydrczi](https://www.reddit.com/r/GrokBot/comments/1ydrczi/)).
- Local models are reachable through Ollama or LM Studio (maintainer, [r/OpenBot_ 1xnpqof](https://www.reddit.com/r/OpenBot_/comments/1xnpqof/)), but users report limits: a model served on localhost with Unsloth would not connect and no tutorial was found ([r/AI_Agents 1wgqz8c](https://www.reddit.com/r/AI_Agents/comments/1wgqz8c/), probably OpenBot); Gemma 4 through Ollama could not edit an XLSX file or read a handwritten PDF ([r/OpenBot_ 1yckr2a](https://www.reddit.com/r/OpenBot_/comments/1yckr2a/)).

## Choosing a route per bot

| Bot is used by | Claude | OpenAI models | Grok |
|---|---|---|---|
| The owner only, on the owner's machine | Own Claude login through the unmodified binary, or an API key | Azure key (Responses for astra models), or own ChatGPT login in a local app | Own `grok login` |
| Other people, or for clients | API key only (Console credits, a cloud platform) | Azure key or OpenAI API key | `XAI_API_KEY` or the seat of the person who uses it |
| Nobody: routines, webhooks, scheduled runs | API key (the vendor rates unattended plan use "Not clear") | Azure key, through the custom endpoint or a Codex provider in `config.toml`; not a ChatGPT login, which OpenAI does not permit for hosted or commercial services | `XAI_API_KEY` |

Codex is a harness, not a model route: Codex signed in with a ChatGPT plan and Codex pointed at an Azure key are different cases. A scheduled agent that should not draw on any plan runs Codex, or the OpenCode harness, on the Azure key.

## Costs

| Item | Cost |
|---|---|
| OpenBot | Free for noncommercial use; EUR 10 a month per person for work |
| Grok Bot, for comparison | USD 30 a month per account on Premium |
| An always-on bot on gpt-6.2-astra at OpenAI list price (USD 8 per million input, 40 per million output) | About USD 24 a day for 2 million input and 0.2 million output tokens, about USD 720 a month (estimate) |
| Mac kept on as the host | About USD 2 to 4 a month of power for a Mac mini class machine (estimate) |

OpenBot's Usage page shows what each agent's work would cost at API prices. On a plan login that is not money spent; on an API key or an Azure endpoint the real figure is the provider's bill, which is what the budget alert watches.

### Costs users report

- **Gemini Pro annual plan, home Mac mini as the server:** USD 86 a year for the model, about a fifth of the Grok Bot cost, used from a MacBook, an Android phone and an iPhone ([r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/)).
- **Three USD 20 plans, a licence and a USD 20 server:** about USD 80 a month against USD 100 for Grok Bot. The top reply (42 points) runs the server on Oracle Cloud's free tier (4 CPU, 24 GB memory, 200 GB disk, pay-as-you-go with a spending cap), which takes the server to zero ([r/GrokBot 1ya7tv3](https://www.reddit.com/r/GrokBot/comments/1ya7tv3/)) [VERIFY: Oracle's free-tier limits and whether OpenBot's server runs on its ARM machines].
- **Token use is disputed.** One user says OpenBot "burns tokens" compared with Grok Bot's harness (r/GrokBot 1ydrczi); another watched a simple web-to-web data task hang while it used up the plan ([r/openclaw 1xnnbsf](https://www.reddit.com/r/openclaw/comments/1xnnbsf/)); former Hermes users find it uses fewer tokens than Hermes ([r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/)). The 200-plus tools loaded per agent by default are one cause users name (see [Best practices](best-practices.md)).
- **Paid extras:** the app's hosted servers are seen as expensive, and users look at Linode or EU providers instead ([r/OpenBot_ 1xs20aq](https://www.reddit.com/r/OpenBot_/comments/1xs20aq/)); Credits pay for images and video.

Model price drives the API routes more than the product does: an agent resends its context at every step, so repeated input dominates the bill, and providers that price repeated (cached) input low cost far less for the same work.

## Sources

- Live Azure test, 2026-12-09: one Azure OpenAI resource, deployments gpt-6.2-astra, gpt-6-astra, gpt-5.6-sol and gpt-5.5, classic and v1 paths, both auth headers; plus the two alias hosts.
- OpenBot at commit 35b1a4a6; issue #3454 and pull request #3486 in nightly-labs/openbot.
- Anthropic: legal and compliance page, Agent SDK overview, Consumer Terms, help articles 15036540, 17154008, 17728952 (Ultra plan), read 2026-12-09. Enforcement history: TechCrunch 2026-04-04, VentureBeat on the 2026-05-13 reversal, Hacker News item 47633396.
- OpenAI: Codex app-server and pricing pages, read 2026-12-09.
- xAI: Grok Build overview, headless scripting, X Subscription pricing and Grok Bot pages, read 2026-12-09.
- Microsoft Learn, "Deployment types for Azure AI Foundry Models", read 2026-12-09.
- Reddit threads linked inline; the full list is on [Sources](../sources.md). Read 2026-12-09.
