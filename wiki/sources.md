---
title: OpenBot - sources
review_by: 2027-03-09
---

# OpenBot - sources

Everything below was read between 2026-12-08 and 2026-12-09. Social posts and pages were read only; nothing was posted, liked or signed up for. Vendor pages and creator posts with referral links or sponsors are marked, because they favour the product they promote.

## Repository access research (2026-12-17)

- OpenBot code: `src/main/github-connector-service.ts`, `github-bot-tokens.ts`, `github-mcp-proxy.ts`, `github-connector-config.ts`, `docs/self-hosting.md`, `apps/auth-api/README.md` (openbot-hub/openbot, the redirect target of nightly-labs/openbot). Basis of the connector table on [Repositories and git access](topics/repositories-and-git-access.md).
- GitHub docs: deploy keys, installation access tokens (up to 500 repositories per token), installing your own App, App visibility ("Any account"), third-party App installs, personal access token policies, Terms of Service (one free machine account), rulesets and plans, REST rulesets, Copilot cloud agent risks; github/github-mcp-server configuration and App authentication.
- Other vendors: Claude Code on the web, GitHub Actions and sandboxing docs; Claude Managed Agents GitHub page; OpenClaw GitHub identity docs; OpenAI and Devin GitHub help pages.
- Practitioners (about 48 sources, 2025-05 to 2026-12): blogs on agent GitHub identities and brokers, Hacker News threads, r/openclaw, Claude Code issues #42849 and #112583. Full list in the knowledge vault note `agent-git-access-benchmark-2026-12`.

## Code and release notes

- OpenBot: https://github.com/nightly-labs/openbot, cloned at commit 35b1a4a6 (2026-12-08, release 0.87.0). Read: README, `CHANGELOG.md` (0.1.0 to 0.87.0), `LICENSE`, `SECURITY.md`, `PRIVACY.md`, `CONTRIBUTING.md`, `docs/` (architecture, providers, agents, events, browser, computer use, messaging, email, Docker, AWS ECS, self-hosted server, hosted servers, self-hosting, multi-tenant hosting, team API, provider terms, webhooks, automation), `packages/contracts/src/` (agents, approvals, licence, billing, feedback) and `src/backend/` (Claude client, stored sign-in, agent store). Issues and discussions through the GitHub API on 2026-12-08: #19476, #20303, #15907, #6167, #15780, #13160, #5221, #9746, #12235, #25268, #26105, #3454, #3460, discussions #3294, #1393, #391; pull requests #3486, #7208.

## Vendor pages

- Synthetify (vendor): https://openbot.run, https://openbot.run/pricing, https://openbot.run/commercial-license (Commercial License Agreement, updated 2026-10-29), https://openbot.run/guides/is-openbot-open-source, https://openbot.run/compare/grok-bot (vendor comparison, not used as evidence).
- Anthropic: the legal and compliance page for Claude Code, the Agent SDK overview, the Consumer Terms, help articles 15036540, 17154008 and 17728952.
- OpenAI: the Codex app-server documentation and the Codex pricing page.
- xAI: Grok Build overview, headless scripting, X Subscription pricing and the Grok Bot page (https://docs.x.ai/x-subscription/grok-bot).
- Microsoft Learn: "Deployment types for Azure AI Foundry Models".

## Live test

- Azure OpenAI, 2026-12-09: one resource with deployments gpt-6.2-astra, gpt-6-astra, gpt-5.6-sol and gpt-5.5; Chat Completions and Responses, the classic and v1 paths, both authentication headers and both alias hosts. Results on [Models and subscriptions](topics/models-and-subscriptions.md#azure-openai).

## YouTube

Thirteen videos about OpenBot, kept from 20 that were checked against their captions (chosen from 77 candidates found with 17 searches; AI-narrated explainers and foreign-language duplicates were left out, and seven videos about CopilotKit's product of the same name were set aside). Every claim used in this wiki links to the second of the video where it is said.

| # | Video | Channel | Date | Kind | Caveat |
|---|---|---|---|---|---|
| 1 | [OpenBot - Full Tutorial & Setup Guide](https://www.youtube.com/watch?v=8vo9fHFuTJs) | Metics Media | 2026-12-06 | VPS setup | Hosting affiliate; free models only |
| 2 | [OpenBot Guide: Run on Local Model for FREE](https://www.youtube.com/watch?v=CiQvUHmWKbk) | Superbash | 2026-12-01 | Local models | Affiliate links; one GPU |
| 3 | [OpenBot: Grok Bot, Dots & Muse... But on YOUR Computer (Tested)](https://www.youtube.com/watch?v=AV9n8iuHiF4) | Agent Mode Hq | 2026-10-29 | Scored test, v0.52.1 | No sponsor; scripted |
| 4 | [You HAVE to try OpenBot](https://www.youtube.com/watch?v=8iX0AcScOFM) | Oliur Online | 2026-11-26 | Three to four weeks of own use | Business use with no licence mentioned |
| 5 | [OpenBot Just Killed GrokBot and All Other Agents](https://www.youtube.com/watch?v=DRmg-fow8co) | Serop | 2026-12-06 | Business use, compliance | Sells consulting; affiliate links |
| 6 | [OpenBot, Better than Grok Bot?](https://www.youtube.com/watch?v=EsZ79kCP5kA) | TradersPost | 2026-11-13 | First-look livestream | Sponsored by a trading firm |
| 7 | [I Replaced Grok Bot With This NEW AI Agent](https://www.youtube.com/watch?v=a-rVP3m5SDc) | Jon Mac | 2026-11-28 | Setup and review | Paid segment; sells a community |
| 8 | [OpenBot: Do you need it for multi-agent setup?](https://www.youtube.com/watch?v=Am2TCXvivJA) | Superbash | 2026-11-30 | Comparison with Grok Bot and Hermes | Affiliate links; short test |
| 9 | [OpenBot vs Grok Bot: A Free Way to Build AI Agents](https://www.youtube.com/watch?v=dFlaFhbrM5w) | John Aspinall | 2026-12-02 | Comparison | Sells training |
| 10 | [I Tested 6 Grok Bot Alternatives](https://www.youtube.com/watch?v=2fj8c3wDp1w) | Flyke | 2026-11-22 | Hands-on roundup | No sponsor; interface only |
| 11 | [OpenBot + Deepseek is the best Grok Bot & Muse Alternative!](https://www.youtube.com/watch?v=iuBuavIinH8) | AICodeKing | 2026-10-27 | Feature walkthrough | Sponsor segment |
| 12 | [Hermes Agent is STILL Better Than You Think!](https://www.youtube.com/watch?v=-wd59FQc5sA) | Eric Michaud | 2026-11-24 | Desk comparison | Sponsor segment; Hermes user |
| 13 | [OpenBot vs Grok Bot: 9 People vs SpaceX](https://www.youtube.com/watch?v=b6MupOJsXfI) | JaySym_AI | 2026-12-04 | Licence, terms and safety research | No sponsor; no hands-on test |

## Instagram

127 posts collected from `#openbot` and the vendor's account @openbot.run; posts about other products called OpenBot were set aside. Most creator posts are "comment OPENBOT for the link" funnels, and some invite links pay the creator credit, so they were used for use cases, never for verdicts. The posts that carried a how-to, a failure or numbers:

- @hisvill (2026-12-03): free only for personal use; work needs a commercial licence that is "not open source". https://www.instagram.com/p/DgdysMVh1TQ/
- @rctechmotion (2026-12-01): Windows setup, the publisher name in SmartScreen, the shared channel, phone pairing, a VPS for always-on. https://www.instagram.com/p/DgaHjBOAfyV/
- @99hud (2026-10-30): one agent per task, each with its own folder and an 08:00 routine. https://www.instagram.com/p/DfIf6HBk0Rq/
- @logitlabs (2026-11-28): release pace, a Claude agent handing work to a Codex agent, "source-available, not open source". https://www.instagram.com/p/DgShTcyIbaj/
- @shaghouzi (2026-11-25): full access by default; backup models. https://www.instagram.com/p/DgLjd1-I-pV/
- @souryatalks (2026-10-30): hosted servers sold out; commercial use needs a licence. https://www.instagram.com/p/DfHsW7iM1MQ/
- @jakub.derda (2026-12-04, not sponsored): 20 agents in five departments; a separately paid server, a hot Mac. https://www.instagram.com/p/Dgh47jxIvNc/
- @gustcodeit (2026-11-23): 16 agents, plan quotas run out, every output reviewed. https://www.instagram.com/p/DgF2wCWTtBr/
- @vinifermo (2026-11-09): a coding team that opens pull requests, managed from the phone. https://www.instagram.com/p/Dfgfs7TOxio/
- @darlanevandro (2026-11-30): competitor monitoring with a WhatsApp summary at 08:00. https://www.instagram.com/p/DgYGwsyRYYL/
- @peesamac (2026-11-30): connecting the wrong account may get it banned. https://www.instagram.com/p/DgWLb5-ivKr/
- @raphaelchaia.adv (2026-12-08, a lawyer): auto-approve off for money and personal-data actions. https://www.instagram.com/p/DgtEAqloDxj/

Instagram was collected with Apify (three runs, USD 0.37 in all). Comments were barely returned, so audience reactions there are not measured.

## X

About 40 posts read through the free syndication endpoint. The ones relied on:

- @OpenBot_, the licence change: free for personal and noncommercial use, commercial use free until 30 November, paid from 1 December. https://x.com/OpenBot_/status/2116183342924300331
- Reactions to it: https://x.com/mrfundman/status/2116551612655165784, https://x.com/NousResearch/status/2116622627989246013 (a competitor).
- @OpenBot_, backup models when a plan's limit is hit (0.40): https://x.com/OpenBot_/status/2111034420794949797; the bug-report loop: https://x.com/OpenBot_/status/2120184718788272154

## Reviews and guides

- bitdoze.com, 2026-11-27: more than a month of use, 220 sessions; terms, resource use, tips. Discloses paid invite links. https://www.bitdoze.com/openbot-review
- husham.com: Windows guide, sandboxing, a separate user. https://www.husham.com/openbot-review-windows-guide-local-ai-agents-workspace
- shaggyrs6 (Substack): a Codex to Grok handoff; Workspace only refused where it cannot be enforced. https://shaggyrs6.substack.com/p/openbot-codex-grok-review
- fongyang (Medium): "Grok Bot still wins on smarts". https://fongyang.medium.com/openbot-review-the-ai-agent-workspace-im-beginning-to-love-997c71a711b5
- agentmsgr.com: "use both"; start agents on Workspace only. https://agentmsgr.com/blog/grok-bot-vs-openbot
- goremy.ai: Vault, CAPTCHAs. https://goremy.ai/blog/articles/openbot-vs-grok-bot-local-agent-teams
- arceapps.com: a best-practice guide for agent teams. https://arceapps.com/blog/openbot-workflows-agent-teams-guide-2026

## Hacker News and Product Hunt

Posts about OpenBot on Hacker News scored 1 to 2 points and drew almost no discussion. The Product Hunt page (https://www.producthunt.com/products/openbot-3) had no reviews.

## Reddit

Collected on 2026-12-09, read only: nothing was posted or voted. Threads were found with free web search; Reddit blocked every free reader, so the text came from the Apify actor `trudax~reddit-scraper-lite` (five runs, 398 posts and comments, USD 1.15). 66 threads were kept, dated 2026-09-15 to 2026-12-07: r/OpenBot_ 36, r/GrokBot 10, r/AI_Agents 6, r/hermesagent 2 and one each in twelve others. 31 are first-hand use, failure or cost reports, reasoned comparisons or maintainer answers; 26 are useful but second-hand; 9 are announcements or promo posts. Six of the 66 are about CopilotKit's product of the same name and three about other projects called OpenBot; those nine were set aside, and the wiki draws on the other 57 (35 about OpenBot, 21 comparisons, one asking which OpenBot is meant).

How to read them:

- On Reddit, "OpenBot" almost always means this product. r/OpenBot_ is its own subreddit, and its maintainer (u/Open_bot) answers in seven threads. Every comparison thread that names a project points at it.
- The name is shared by at least three more projects (CopilotKit's open.bot, regnull/openbot and openbots.foundation), so each claim was pinned to its project before use.
- No thread reports OpenBot on Azure OpenAI.
- r/OpenBot_ carries templated promo posts from bot accounts, so its scores count for less than r/GrokBot's.
- Points and comments are as read on 2026-12-09.

Threads the wiki cites:

| Thread | Date | Points / comments | What it adds |
|---|---|---|---|
| [r/GrokBot 1y514vi](https://www.reddit.com/r/GrokBot/comments/1y514vi/) | 2026-11-25 | 150 / 95 | Grok Bot to OpenBot on a yearly Gemini Pro plan, about USD 86 a year, the server on a Mac mini; top reply: only with a computer that is always on |
| [r/OpenBot_ 1y8ijrl](https://www.reddit.com/r/OpenBot_/comments/1y8ijrl/) | 2026-11-29 | 49 / 18 | Coming from Hermes: simpler and fewer tokens; image generation through the Codex provider |
| [r/OpenBot_ 1ybcjaz](https://www.reddit.com/r/OpenBot_/comments/1ybcjaz/) | 2026-12-02 | 35 / 4 | A StreamDeck plugin built with OpenBot (MIT) |
| [r/GrokBot 1ya7tv3](https://www.reddit.com/r/GrokBot/comments/1ya7tv3/) | 2026-12-01 | 33 / 60 | About USD 80 a month (three plans, a licence, a server) against USD 100; top reply (42 points): the Oracle Cloud free tier makes the server free |
| [r/MistralAI 1y287dc](https://www.reddit.com/r/MistralAI/comments/1y287dc/) | 2026-11-21 | 26 / 14 | Mistral and Claude in OpenBot "works fine" |
| [r/GrokBot 1y39nct](https://www.reddit.com/r/GrokBot/comments/1y39nct/) | 2026-11-23 | 19 / 32 | Moving after a Facebook ban on a Grok Bot computer; advice to route traffic through one's own machine |
| [r/OpenBot_ 1yfdg01](https://www.reddit.com/r/OpenBot_/comments/1yfdg01/) | 2026-12-07 | 18 / 6 | Coming from Hermes: a plan usage meter; Claude and ChatGPT plans of USD 20 are enough |
| [r/OpenBot_ 1yb6002](https://www.reddit.com/r/OpenBot_/comments/1yb6002/) | 2026-12-02 | 15 / 13 | Maintainer: one account and one container per person for a family |
| [r/OpenBot_ 1y86s3n](https://www.reddit.com/r/OpenBot_/comments/1y86s3n/) | 2026-11-29 | 13 / 11 | Maintainer on plan terms: the unmodified Antigravity runtime over ACP, the unmodified Claude Code CLI |
| [r/OpenBot_ 1xnpqof](https://www.reddit.com/r/OpenBot_/comments/1xnpqof/) | 2026-11-04 | 11 / 20 | The maintainer's welcome post: engines, local models, data on the host, the licence; Tailscale for several devices |
| [r/GrokBot 1ydrczi](https://www.reddit.com/r/GrokBot/comments/1ydrczi/) | 2026-12-05 | 11 / 13 | Grok Bot's harness judged better; more than 200 tools load by default, one user stripped 123 and pinned a version |
| [r/GrokBot 1xqrax1](https://www.reddit.com/r/GrokBot/comments/1xqrax1/) | 2026-11-08 | 9 / 35 | Switchers: slow phone app, few connectors, several windows per bot, a very active developer, migration rebuilt through the API |
| [r/SelfHosting 1xpwnes](https://www.reddit.com/r/SelfHosting/comments/1xpwnes/) | 2026-11-07 | 9 / 26 | Reusing a Claude plan: OpenBot and Rakazo closest to Grok Bot; OpenBot would not stay connected and kept suggesting a server |
| [r/hermesagent 1y64c9n](https://www.reddit.com/r/hermesagent/comments/1y64c9n/) | 2026-11-26 | 9 / 20 | Hermes has better memory, OpenBot better apps; concern about messages on the vendor's servers; the licence |
| [r/OpenBot_ 1ydz9ad](https://www.reddit.com/r/OpenBot_/comments/1ydz9ad/) | 2026-12-06 | 7 / 11 | Claude Pro works; do not route Claude or GPT through the Gemini Antigravity allowance |
| [r/OpenBot_ 1y5qky9](https://www.reddit.com/r/OpenBot_/comments/1y5qky9/) | 2026-11-26 | 6 / 1 | Promo posts from bot accounts in the subreddit |
| [r/AI_Agents 1y5x5uo](https://www.reddit.com/r/AI_Agents/comments/1y5x5uo/) | 2026-11-26 | 5 / 21 | ChatGPT Dot, Grok Bot and OpenBot; a team of agents against one agent |
| [r/AI_Agents 1xtnz2k](https://www.reddit.com/r/AI_Agents/comments/1xtnz2k/) | 2026-11-11 | 5 / 16 | Developer workflow: read-only first, one agent, changes through pull requests |
| [r/AI_Agents 1wwxf5g](https://www.reddit.com/r/AI_Agents/comments/1wwxf5g/) | 2026-10-03 | 5 / 11 | Starting with OpenBot and Hermes: permissions matter more than the model; read and draft before send |
| [r/SelfHostedAI 1xgstht](https://www.reddit.com/r/SelfHostedAI/comments/1xgstht/) | 2026-10-27 | 5 / 7 | Codex and Claude Code on their plans on an isolated Windows machine; checksum the installer, cap the key, back up the workspace |
| [r/OpenBot_ 1y8t8j7](https://www.reddit.com/r/OpenBot_/comments/1y8t8j7/) | 2026-11-29 | 5 / 7 | An agent used the vendor's hosted pages instead of a local file; paid Credits override image generation and switch back on after updates |
| [r/OpenBot_ 1xsxcbm](https://www.reddit.com/r/OpenBot_/comments/1xsxcbm/) | 2026-11-10 | 5 / 6 | Maintainer: mentions and agent-to-agent messages work only within one server |
| [r/GrokBot 1xcr8na](https://www.reddit.com/r/GrokBot/comments/1xcr8na/) | 2026-10-22 | 5 / 5 | CAPTCHA refusals on Claude Haiku, GLM and DeepSeek; check for duplicate bookings after a reconnect |
| [r/OpenBot_ 1xs20aq](https://www.reddit.com/r/OpenBot_/comments/1xs20aq/) | 2026-11-09 | 5 / 4 | A Grok Bot user running it locally; hosted servers seen as expensive |
| [r/OpenBot_ 1y6h1l3](https://www.reddit.com/r/OpenBot_/comments/1y6h1l3/) | 2026-11-27 | 5 / 4 | "Which OpenBot is this?" The maintainer confirms openbot.run |
| [r/AI_Agents 1xuqnj3](https://www.reddit.com/r/AI_Agents/comments/1xuqnj3/) | 2026-11-12 | 4 / 19 | A six-person business: consumer plans cannot back a shared tool; LibreChat on a private Azure VM |
| [r/mausbot 1xrf2rb](https://www.reddit.com/r/mausbot/comments/1xrf2rb/) | 2026-11-09 | 4 / 15 | MausBot preferred for business; mixes two OpenBots up |
| [r/AI_Agents 1wgqz8c](https://www.reddit.com/r/AI_Agents/comments/1wgqz8c/) | 2026-09-15 | 4 / 7 | A model served on localhost with Unsloth would not connect (probably OpenBot) |
| [r/OpenBot_ 1xutdo5](https://www.reddit.com/r/OpenBot_/comments/1xutdo5/) | 2026-11-13 | 3 / 15 | OpenBot over MausBot: interface and update pace; bots not queued for the computer or browser |
| [r/OpenBot_ 1yacik9](https://www.reddit.com/r/OpenBot_/comments/1yacik9/) | 2026-12-01 | 3 / 9 | The Mac app timed out adding a remote VPS on 0.81.3; resolved |
| [r/OpenBot_ 1yckr2a](https://www.reddit.com/r/OpenBot_/comments/1yckr2a/) | 2026-12-04 | 3 / 3 | A local Gemma model could not edit XLSX or read handwritten PDFs |
| [r/OpenBot_ 1yf2gua](https://www.reddit.com/r/OpenBot_/comments/1yf2gua/) | 2026-12-07 | 3 / 2 | Ad accounts run through the browser agent; ban risk |
| [r/GrokBot 1yc1bix](https://www.reddit.com/r/GrokBot/comments/1yc1bix/) | 2026-12-03 | 2 / 18 | "Grok Bot but you use your ChatGPT/Claude/Gemini subscription" |
| [r/OpenBot_ 1yf9qvw](https://www.reddit.com/r/OpenBot_/comments/1yf9qvw/) | 2026-12-07 | 2 / 10 | Credits for images and video; an unverified claim that commercial use requires the vendor's server |
| [r/GrokBot 1xga2yt](https://www.reddit.com/r/GrokBot/comments/1xga2yt/) | 2026-10-26 | 2 / 9 | Too many options; Hermes called a rabbit hole |
| [r/OpenBot_ 1yco23p](https://www.reddit.com/r/OpenBot_/comments/1yco23p/) | 2026-12-04 | 2 / 9 | One model pool runs coding and tests one after another; split work by independence |
| [r/OpenBot_ 1ydwyka](https://www.reddit.com/r/OpenBot_/comments/1ydwyka/) | 2026-12-06 | 2 / 8 | Workspace only breaks Docker and local servers; MCP tools reach other agents |
| [r/OpenBot_ 1y4vp6h](https://www.reddit.com/r/OpenBot_/comments/1y4vp6h/) | 2026-11-25 | 2 / 5 | Bots on different servers cannot talk; Slack or a message board as a workaround |
| [r/OpenBot_ 1y2hcwc](https://www.reddit.com/r/OpenBot_/comments/1y2hcwc/) | 2026-11-22 | 2 / 2 | Composio and Zapier MCP servers fail with the Antigravity provider |
| [r/OpenBot_ 1xtez5d](https://www.reddit.com/r/OpenBot_/comments/1xtez5d/) | 2026-11-11 | 2 / 1 | A content job logged complete although its check failed |
| [r/OpenBot_ 1xqndx1](https://www.reddit.com/r/OpenBot_/comments/1xqndx1/) | 2026-11-08 | 2 / 1 | The Android app relays through the vendor's servers |
| [r/OpenBot_ 1xy7fd8](https://www.reddit.com/r/OpenBot_/comments/1xy7fd8/) | 2026-11-17 | 2 / 1 | Provider runtimes fill the server's disk |
| [r/OpenBot_ 1ydlxj2](https://www.reddit.com/r/OpenBot_/comments/1ydlxj2/) | 2026-12-05 | 1 / 14 | How free it is: noncommercial only; enforcement an "honor system" (unverified) |
| [r/OpenBot_ 1ybvsp6](https://www.reddit.com/r/OpenBot_/comments/1ybvsp6/) | 2026-12-03 | 1 / 8 | Maintainer: Gemini account pooling switched off for suspension risk; pooling "got us banned from Antigravity" |
| [r/AI_Agents 1x5qm9i](https://www.reddit.com/r/AI_Agents/comments/1x5qm9i/) | 2026-10-14 | 1 / 4 | Windows app could not reach the account service |
| [r/OpenBot_ 1xt0sgy](https://www.reddit.com/r/OpenBot_/comments/1xt0sgy/) | 2026-11-10 | 1 / 0 | A server-hosted agent blocked by a hotel site, even through a residential proxy |
| [r/OpenBot_ 1y8moa8](https://www.reddit.com/r/OpenBot_/comments/1y8moa8/) | 2026-11-29 | 0 / 15 | A USD 45 "Claude Max" reseller; replies: stolen accounts or a weaker model |
| [r/OpenBot_ 1y80nsq](https://www.reddit.com/r/OpenBot_/comments/1y80nsq/) | 2026-11-29 | 0 / 14 | Maintainer: adding an API key and a model on Windows |
| [r/hermesagent 1ydrcsc](https://www.reddit.com/r/hermesagent/comments/1ydrcsc/) | 2026-12-05 | 0 / 9 | A Hermes bot mode tuned for months on DeepSeek through OpenCode Go |
| [r/openclaw 1xnnbsf](https://www.reddit.com/r/openclaw/comments/1xnnbsf/) | 2026-11-04 | 0 / 5 | A simple web-to-web data task hung while using up the plan; OpenBot rated above OpenClaw and Hermes; MausBot for admin work (Spanish) |
| [r/OpenBot_ 1y9e1it](https://www.reddit.com/r/OpenBot_/comments/1y9e1it/) | 2026-11-30 | 0 / 4 | Uninstalled over full access; replies: workspace only, Computer Use off, a container or VM |
| [r/OpenBot_ 1xtkld3](https://www.reddit.com/r/OpenBot_/comments/1xtkld3/) | 2026-11-11 | 0 / 1 | Defender and McAfee deleted the Windows installer |
