---
title: OpenBot - OpenBot and Grok Bot
review_by: 2027-03-09
---

# OpenBot - OpenBot and Grok Bot

Grok Bot is xAI's hosted bot team on one shared cloud computer per account (see the Grok Bot wiki). Both OpenBots were built as its open alternative. This page compares them on the points where a choice is made.

## Where OpenBot is better

| Point | Grok Bot | Synthetify OpenBot | CopilotKit OpenBot |
|---|---|---|---|
| Model | Chosen by xAI | Any engine the owner runs: Claude, Codex, Grok, Gemini, Hermes, an Azure or local endpoint; per agent | Any model per Bot, plus brought agents |
| Usage limits | One weekly pool per seat, shared with Grok and Grok Build | The owner's own plans and keys; a pool of up to 100 accounts per engine and up to eight backup models | The owner's keys or plans |
| Where it runs | United States cloud | Owner's computer, own server, Docker, or a hosted server in Amsterdam, Germany or the United States | Owner's laptop, own Kubernetes, or OpenBot Cloud |
| Separation of bots | All bots share one computer, Vault and apps | One folder per agent on one machine (the sandbox is opt-in) | A container per person, per Bot in Isolated mode |
| Coding | A coding agent's login placed on the shared computer | The agent is Claude Code or Codex, with the owner's setup | A Claude Agent SDK or OpenAI Agents SDK engine |
| Approvals and audit | Cards and written rules; Auto Review | Off by default | On by default, in policy, with an audit row before every action |
| Price | USD 30 to 200 a month per account | Free for personal use; EUR 10 a month per person for work | Free Desktop; up to USD 29 per active user for Business |
| Import | - | Imports Grok Bot agents: instructions, avatar, skills, routines, memories (not chats) | - |

## Where Grok Bot is better

| Point | Grok Bot | OpenBot |
|---|---|---|
| Upkeep | The vendor runs everything; the bots work while the owner's computer is off | The owner keeps a machine on (Synthetify) or runs containers (CopilotKit), and absorbs near-daily releases |
| Polish | One product with one model, tuned together | Synthetify drives a dozen third-party tools, each with its own failures; CopilotKit's setup assumes an engineer |
| Safe defaults | Approvals and drafts are the documented habit | Synthetify starts at full access with auto-approve |
| Data safety record | Reported incidents are unrequested actions and data exposure (bank details posted in a company Slack, a discount code mailed to a whole list), not lost work; see the Grok Bot wiki, security | Synthetify has open reports of lost routine work and a scheduler that stops, besides the full-access risk (see [Security and governance](security-and-governance.md)) |
| Social signal | A large user community (r/GrokBot, the Cursor forum) | Synthetify has its own subreddit, r/OpenBot_, where the maintainer answers, but much of its reach comes from creator videos with referral links and the subreddit carries templated promo posts; CopilotKit has no first-hand user report on Reddit |
| Browser work | Solves CAPTCHAs, reads XLSX and handwritten PDFs | Refusals on CAPTCHAs with several models; a local model could not edit XLSX ([r/GrokBot 1xcr8na](https://www.reddit.com/r/GrokBot/comments/1xcr8na/), [r/OpenBot_ 1yckr2a](https://www.reddit.com/r/OpenBot_/comments/1yckr2a/)) |
| Harness | One tuned product | More than 200 tools load by default and tools leak between bots; users say it burns tokens ([r/GrokBot 1ydrczi](https://www.reddit.com/r/GrokBot/comments/1ydrczi/)), while former Hermes users find it uses fewer ([r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/)) |

## What independent users concluded

- A paying team running several ChatGPT Pro and Max accounts in Synthetify OpenBot: "Grok-based bots win on almost every axis; OpenBot wins mainly on price." Their pain points were permission prompts that did not persist, computer-use prompts despite full access, and no fallback to a second ChatGPT account; the maintainer fixed two of the three the next day (discussion #3294, 2026-10-26).
- A reviewer on Medium: "Grok Bot still wins on smarts" (fongyang).
- agentmsgr.com: "use both"; both cost about what the AI plan costs; OpenBot agents are coding tools underneath; start agents on Workspace only.
- On CopilotKit: "Grok Bot tries to make the machinery disappear. OpenBot makes the machinery governable." (Blackwellboy, X article, 2026-08-21, after a hands-on test on a local model).
- The only scored head-to-head (Tengency AI, two YouTube videos): the same two jobs, a form filled without submitting and a sourced research table. CopilotKit OpenBot on a Claude API key scored 24 against Grok Bot's 33 and cost USD 17.57 for both jobs (2026-11-01); after version 1.0, on DeepSeek, it scored 30 against 31 for 6 cents (2026-11-17). The creator's lesson: the cheap model got the facts right and slipped on judgement.
- Creators who used Synthetify OpenBot for weeks (Oliur Online, Jon Mac, AICodeKing, John Aspinall) still recommend Grok Bot to most people and OpenBot to those who want model control and their own plans. One team (Superbash) calls the shared channel its main gain: Claude marks the video cuts, a person corrects the list, then Codex makes the cuts, in one conversation; they plan to cancel a USD 200 Grok Bot plan used mainly as a phone relay.
- On Reddit, 66 threads read (September to early December 2026) agree on one line: on an always-on computer and plans already paid for, Synthetify OpenBot replaces Grok Bot at a fraction of the cost ([r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/), 150 points); on a laptop, or for someone who wants no setup, Grok Bot stays (same thread, top reply). A user who compared the two harnesses at length calls Grok Bot's better ([r/GrokBot 1ydrczi](https://www.reddit.com/r/GrokBot/comments/1ydrczi/)).

Both vendors publish comparison pages that favour themselves: openbot.run claims to be "better on 8 of 14 topics, Grok Bot on 0"; open.bot lists any model, brought agents, self-hosting, built-in approvals and MIT as its advantages. Neither was used as evidence above.

## Moving from Grok Bot

1. Add Synthetify's export agent inside Grok Bot and ask it to "Export my agents for OpenBot".
2. Import the zip in OpenBot. Name, instructions, avatar, skills, routines and memories carry over; workspace files land in `imported/`; chat history does not (`README.md:395-399`).
3. Set each imported agent's engine, model and access level; imported agents inherit the full-access default.
4. Reconnect apps: Grok Bot's connectors do not move.

## Running both

The routes combine. A Grok Bot account can keep the work that needs a computer that is always on and nobody maintains, while OpenBot runs the agents that need a specific model, a coding agent or data kept off a United States cloud. On one X Subscription seat, Grok agents in OpenBot and bots in Grok Bot spend the same weekly pool (https://docs.x.ai/x-subscription/grok-bot).

## Sources

- GitHub discussion #3294 in nightly-labs/openbot (2026-10-26).
- Reviews: agentmsgr.com, fongyang on Medium, Blackwellboy on X, bitdoze.com; vendor pages openbot.run/compare/grok-bot and open.bot/comparisons/grok-bot. Read 2026-12-09.
- Grok Bot facts: the Grok Bot wiki in this workspace, product facts and delivery routes.
