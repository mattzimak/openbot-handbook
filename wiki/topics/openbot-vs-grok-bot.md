---
title: OpenBot - OpenBot and Grok Bot
review_by: 2027-03-09
---

# OpenBot - OpenBot and Grok Bot

Grok Bot is xAI's hosted bot team on one shared cloud computer per account (see the Grok Bot wiki). OpenBot was built as its open alternative. This page compares the two on the points where a choice is made, then lists the other alternatives users weigh against OpenBot.

## Where OpenBot is better

| Point | Grok Bot | OpenBot |
|---|---|---|
| Model | Chosen by xAI | Any engine the owner runs: Claude, Codex, Grok, Gemini, Hermes, an Azure or local endpoint; per agent |
| Usage limits | One weekly pool per seat, shared with Grok and Grok Build | The owner's own plans and keys; a pool of up to 100 accounts per engine and up to eight backup models |
| Where it runs | United States cloud | Owner's computer, own server, Docker, or a hosted server in Amsterdam, Germany or the United States |
| Separation of bots | All bots share one computer, Vault and apps | One folder per agent on one machine (the sandbox is opt-in) |
| Coding | A coding agent's login placed on the shared computer | The agent is Claude Code or Codex, with the owner's setup |
| Price | USD 30 to 200 a month per account | Free for personal use; EUR 10 a month per person for work, plus the model plans and any server (see [Models and subscriptions](models-and-subscriptions.md), costs) |
| Windows per bot | One conversation per bot | Several windows per bot, plus shared channels ([r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/)) |
| Usage meter | The seat's weekly pool | A meter for each ChatGPT, Claude and Gemini plan, which users single out ([r/OpenBot_ 1yfdg01](https://www.reddit.com/r/OpenBot_/comments/1yfdg01/)) |
| Import | - | Imports Grok Bot agents: instructions, avatar, skills, routines, memories (not chats) |

## Where Grok Bot is better

| Point | Grok Bot | OpenBot |
|---|---|---|
| Upkeep | The vendor runs everything; the bots work while the owner's computer is off | The owner keeps a machine or server on and absorbs near-daily releases; users say the app keeps suggesting a paid server ([r/SelfHosting 1xpwnes](https://www.reddit.com/r/SelfHosting/comments/1xpwnes/), [r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/)) |
| Polish | One product with one model, tuned together | OpenBot drives a dozen third-party tools, each with its own failures; the phone app took about 5 seconds to load for one user ([r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/)) |
| Safe defaults | Approvals and drafts are the documented habit | OpenBot starts at full access with auto-approve |
| Data safety record | Reported incidents are unrequested actions and data exposure (bank details posted in a company Slack, a discount code mailed to a whole list), not lost work; see the Grok Bot wiki, security | OpenBot has open reports of lost routine work and a scheduler that stops, besides the full-access risk (see [Security and governance](security-and-governance.md)) |
| Social signal | A large user community (r/GrokBot, the Cursor forum) | OpenBot has its own subreddit, r/OpenBot_, where the maintainer answers, but much of its reach comes from creator videos with referral links and the subreddit carries templated promo posts |
| Connectors | Native connectors for common apps, and Cursor credits included in the plan ([r/GrokBot 1ya7tv3](https://www.reddit.com/r/GrokBot/comments/1ya7tv3/)) | Few native connectors (no Gmail; Google Workspace was waiting for review in November), most reached through Composio; no finance connectors ([r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/), [r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/)) |
| Several users | Each person has an own account | Several users of one host share its bots and chats; separate people need separate accounts and containers (r/GrokBot 1y514vi; see [Use cases](use-cases.md)) |
| Browser work | Solves CAPTCHAs, reads XLSX and handwritten PDFs | Refusals on CAPTCHAs with several models; a local model could not edit XLSX ([r/GrokBot 1xcr8na](https://www.reddit.com/r/GrokBot/comments/1xcr8na/), [r/OpenBot_ 1yckr2a](https://www.reddit.com/r/OpenBot_/comments/1yckr2a/)) |
| Harness | One tuned product | More than 200 tools load by default and tools leak between bots; users say it burns tokens ([r/GrokBot 1ydrczi](https://www.reddit.com/r/GrokBot/comments/1ydrczi/)), while former Hermes users find it uses fewer ([r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/)) |

## What independent users concluded

- A paying team running several ChatGPT Pro and Max accounts in Synthetify OpenBot: "Grok-based bots win on almost every axis; OpenBot wins mainly on price." Their pain points were permission prompts that did not persist, computer-use prompts despite full access, and no fallback to a second ChatGPT account; the maintainer fixed two of the three the next day (discussion #3294, 2026-10-26).
- A reviewer on Medium: "Grok Bot still wins on smarts" (fongyang).
- agentmsgr.com: "use both"; both cost about what the AI plan costs; OpenBot agents are coding tools underneath; start agents on Workspace only.
- Creators who used OpenBot for weeks (Oliur Online, Jon Mac, AICodeKing, John Aspinall) still recommend Grok Bot to most people and OpenBot to those who want model control and their own plans. One team (Superbash) calls the shared channel its main gain: Claude marks the video cuts, a person corrects the list, then Codex makes the cuts, in one conversation; they plan to cancel a USD 200 Grok Bot plan used mainly as a phone relay.
- On Reddit, the threads read (September to early December 2026) agree on one line: on an always-on computer and plans already paid for, OpenBot replaces Grok Bot at a fraction of the cost ([r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/), 150 points); on a laptop, or for someone who wants no setup, Grok Bot stays (same thread, top reply). A user who compared the two harnesses at length calls Grok Bot's better ([r/GrokBot 1ydrczi](https://www.reddit.com/r/GrokBot/comments/1ydrczi/)). One reply puts the product in a sentence: "it is Grok Bot but you use your ChatGPT/Claude/Gemini subscription" ([r/GrokBot 1yc1bix](https://www.reddit.com/r/GrokBot/comments/1yc1bix/)).
- A long r/GrokBot thread of switchers praises how often the developer ships and answers, and notes the cost of moving: one user rebuilt the setup through the API rather than by hand ([r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/)). Another finds Claude Sonnet in OpenBot close to the Grok Bot of earlier months (same thread) [VERIFY: single user].

The vendor publishes a comparison page that favours itself: openbot.run claims to be "better on 8 of 14 topics, Grok Bot on 0". It was not used as evidence above.

## Other alternatives users compare

Reddit threads weigh OpenBot against several other bot-team products. Each line is a user view, not a test.

| Alternative | Where users find it better | Where users find OpenBot better |
|---|---|---|
| MausBot / OpenMausBot | Deeper harness controls for business ([r/mausbot 1xrf2rb](https://www.reddit.com/r/mausbot/comments/1xrf2rb/)); separate chats per bot (r/GrokBot 1y514vi); an Apache 2.0 licence, which moved one user away from OpenBot's PolyForm Noncommercial ([r/SelfHostedAI 1xgstht](https://www.reddit.com/r/SelfHostedAI/comments/1xgstht/)); admin and accounting work ([r/openclaw 1xnnbsf](https://www.reddit.com/r/openclaw/comments/1xnnbsf/)) | A more intuitive interface and near-daily updates; MausBot's cloud provisioning broke mid-workflow for one user ([r/OpenBot_ 1xutdo5](https://www.reddit.com/r/OpenBot_/comments/1xutdo5/)) |
| Hermes | Better memory ([r/hermesagent 1y64c9n](https://www.reddit.com/r/hermesagent/comments/1y64c9n/)); a bot mode tuned for three months runs three times faster than Grok Bot on DeepSeek through OpenCode Go at USD 10 ([r/hermesagent 1ydrcsc](https://www.reddit.com/r/hermesagent/comments/1ydrcsc/)) [VERIFY: single user] | Simpler, fewer tokens, better desktop and phone apps (r/hermesagent 1y64c9n, r/OpenBot_ 1y8ijrl, r/OpenBot_ 1yfdg01); Hermes is called "a rabbit hole" to set up ([r/GrokBot 1xga2yt](https://www.reddit.com/r/GrokBot/comments/1xga2yt/)) |
| OpenClaw | - | Rated above OpenClaw by users who moved ([r/openclaw 1xnnbsf](https://www.reddit.com/r/openclaw/comments/1xnnbsf/), r/OpenBot_ 1y8ijrl) |
| Rakazo | Named with OpenBot as the closest to Grok Bot on a Claude plan; OpenBot "won't stay connected" for that user ([r/SelfHosting 1xpwnes](https://www.reddit.com/r/SelfHosting/comments/1xpwnes/)) | - |
| LibreChat on a private Azure VM | A six-person business that needed one shared tool chose it, because consumer ChatGPT and Claude plans cannot back a shared tool ([r/AI_Agents 1xuqnj3](https://www.reddit.com/r/AI_Agents/comments/1xuqnj3/)) | - |

An r/AI_Agents thread on ChatGPT Dot, Grok Bot and OpenBot turns into a debate on a team of agents against one agent: agents confuse each other's work and cost tokens, but mirror how people split work ([r/AI_Agents 1y5x5uo](https://www.reddit.com/r/AI_Agents/comments/1y5x5uo/)). One user keeps OpenBot as a build agent and Muse for daily life (r/OpenBot_ 1yfdg01).

## Moving from Grok Bot

1. Add Synthetify's export agent inside Grok Bot and ask it to "Export my agents for OpenBot".
2. Import the zip in OpenBot. Name, instructions, avatar, skills, routines and memories carry over; workspace files land in `imported/`; chat history does not (`README.md:395-399`).
3. Set each imported agent's engine, model and access level; imported agents inherit the full-access default.
4. Reconnect apps: Grok Bot's connectors do not move, and they cannot be exported either. The list lives on Grok Bot's servers; the Mac app caches only the number of connected apps (seen 2026-12-17). Write the list down from Grok Bot's settings first, then connect each app in OpenBot's Marketplace and limit it to the agents that use it ([Product facts](product-facts-synthetify.md#connected-apps-mcp)).

## Running both

The routes combine. A Grok Bot account can keep the work that needs a computer that is always on and nobody maintains, while OpenBot runs the agents that need a specific model, a coding agent or data kept off a United States cloud. On one X Subscription seat, Grok agents in OpenBot and bots in Grok Bot spend the same weekly pool (https://docs.x.ai/x-subscription/grok-bot).

## Sources

- GitHub discussion #3294 in nightly-labs/openbot (2026-10-26).
- Reviews: agentmsgr.com, fongyang on Medium, bitdoze.com; vendor page openbot.run/compare/grok-bot. Read 2026-12-09.
- Reddit threads linked inline; the full list is on [Sources](../sources.md). Read 2026-12-09.
- Grok Bot facts: the Grok Bot wiki in this workspace, product facts and delivery routes.
